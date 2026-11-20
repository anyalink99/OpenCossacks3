"""Verify subsystem evidence in native bodies with established boundaries."""
from collections import Counter, defaultdict
import re

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM

from build import SCHEMA
from residual_layout import call_target, import_thunk


# Delphi 7 System.pas VMT lifecycle offsets. Override evidence is valid only
# when the relocated pointer differs from the corresponding parent slot.
LIFECYCLE = {-12: 'NewInstance', -8: 'FreeInstance', -4: 'Destroy'}
CLASS_ROLES = {
    'TXArrowBrush': 'render_assets', 'TXLightPatterns': 'render_assets',
    'TXParticleCube': 'render_assets', 'TXParticleItem': 'render_assets',
    'TXParticleCollection': 'render_assets', 'TXParticleCubeManager': 'render_assets',
    'TXCollisionInertia': 'world_navigation', 'TXGameObjectsGrid': 'world_navigation',
    'TXTerrainDataLite': 'world_navigation', 'TXTopology': 'world_navigation',
    'TXUserProfile': 'persistence', 'TXAction': 'gameplay', 'TXActionGroup': 'gameplay',
    'TXScenario': 'gameplay', 'TXScenarioList': 'gameplay',
    'TXRenderShaderLOD': 'render_assets', 'TXRenderShaderLODList': 'render_assets',
    'TXShaderLOD': 'render_assets', 'TXShaderLODList': 'render_assets',
    'TOSWContext': 'render_assets', 'TOSWWin32Context': 'render_assets',
    'TOSWContextManager': 'render_assets', 'TOSWStateCache': 'render_assets',
    'TOSWContextHandle': 'render_assets', 'TOSWVirtualHandle': 'render_assets',
    'TOSWGLSLHandle': 'render_assets', 'TOSWProgramHandle': 'render_assets',
    'TOSWRBOHandle': 'render_assets', 'TOSWFBOHandle': 'render_assets',
    'TXDecalProperty': 'render_assets', 'TXFrameAnimationProperty': 'render_assets',
    'TXMaterialProperty': 'render_assets', 'TXMeshChildrenProperty': 'render_assets',
    'TXMeshMaterialProperty': 'render_assets', 'TXPFXProperty': 'render_assets',
    'TXSoundProperty': 'audio', 'TXCollisionMaskProperty': 'world_navigation',
    'TXCollisionMeshProperty': 'world_navigation',
}
UNIT_ROLES = {
    'XArrowBrush': ('TXArrowBrush', 'render_assets'),
    'XSedimentInterface': ('TXParticleCube', 'render_assets'),
    'XLightPatterns': ('TXLightPatterns', 'render_assets'),
}
CONFIRMED_ANONYMOUS = {
    '_Unit100': ('TOSWContext', 'render_assets'),
    '_Unit104': ('TOSWStateCache', 'render_assets'),
    '_Unit146': ('TXRenderShaderLOD', 'render_assets'),
    '_Unit227': ('TOSWWin32Context', 'render_assets'),
    '_Unit266': ('TXTerrainDataLite', 'world_navigation'),
    '_Unit273': ('TXCollisionInertia', 'world_navigation'),
    '_Unit317': ('TXGameObjectsGrid', 'world_navigation'),
    '_Unit329': ('TXUserProfile', 'persistence'),
}


def lifecycle_slots(image, classes):
    for vmt, cls in classes.items():
        parent = cls['parent']
        parent_cell = image.relocations.get(vmt - 36)
        if not parent or image.relocations.get(parent_cell) != parent:
            continue
        for offset, name in LIFECYCLE.items():
            slot = vmt + offset
            target = image.relocations.get(slot)
            parent_target = image.relocations.get(parent + offset)
            row = image.row(target) if target else None
            if parent_target and target != parent_target and row and row[4] == 'CODE':
                yield (vmt, slot, target, name)


def constructor_use(image, vmt, constructor):
    """Find Delphi's DL=1, EAX=class, CALL constructor sequence."""
    class_cell = vmt - 76
    for site in image.references.get(class_cell, ()):
        row = image.row(site)
        if not row or row[4] != 'CODE':
            continue
        try:
            raw = image.read(site - 3, 12)
        except ValueError:
            continue
        if raw[:3] == b'\xb2\x01\xa1' and raw[7] == 0xe8:
            target = site + 9 + int.from_bytes(raw[8:], 'little', signed=True)
            if target == constructor:
                return site - 3


def class_domains(image, idr, classes, types, overrides, bodies):
    """Use concrete class roles and exact address links to attribute bodies."""
    typed = {label.split(' TypeInfo', 1)[0]: lo for lo, _, label, _ in types if label.endswith(' [tk=7]')}
    by_name = defaultdict(set)
    for vmt, cls in classes.items():
        by_name[cls['name']].add(vmt)
    single = {name: next(iter(vmts)) for name, vmts in by_name.items() if len(vmts) == 1}
    special = list(lifecycle_slots(image, classes))
    class_slots = defaultdict(set)
    for vmt, slot, target, _ in special:
        class_slots[vmt].add((slot, target))
    direct = defaultdict(list)
    for vmt, slot, target, method in special:
        cls = classes[vmt]['name']
        if cls in CLASS_ROLES and vmt == single.get(cls):
            direct[target].append((CLASS_ROLES[cls], f'{cls}.{method} VMT slot at {slot:#x}'))
    for address, slots in overrides.items():
        for vmt, slot in sorted(slots):
            cls = classes[vmt]['name']
            if cls in CLASS_ROLES and vmt == single.get(cls):
                direct[address].append((CLASS_ROLES[cls], f'{cls} VMT override at {slot:#x}'))

    declared = defaultdict(set)
    for address, parts in idr.items():
        if len(parts) != 3 or parts[1] not in single:
            continue
        cls_vmt = single[parts[1]]
        span = image.span(address)
        if parts[2] in ('Create', 'Destroy') and ((span and span[2] == address)
                or any(at == address for _, at in class_slots[cls_vmt])):
            declared[parts[0]].add((parts[1], address))
        if category := CLASS_ROLES.get(parts[1]):
            direct[address].append((category, f'IDR method of {parts[1]}, VMT at {single[parts[1]]:#x}'))

    units = {}
    for unit, (name, category) in UNIT_ROLES.items():
        if (rtti := typed.get(f'{unit}.{name}')) and name in single:
            units[unit] = (category, f'{unit}.{name} TypeInfo at {rtti:#x}')
    for unit, (name, category) in CONFIRMED_ANONYMOUS.items():
        vmt = single.get(name)
        if not vmt or not any(cls == name for cls, _ in declared[unit]):
            continue
        vmt_entries = {target for c, _, target, _ in special if c == vmt and idr.get(target, ('',))[0] == unit}
        vmt_entries.update(target for target, slots in overrides.items()
                           if idr.get(target, ('',))[0] == unit and any(c == vmt for c, _ in slots))
        unrelated = {cls for cls, _ in declared[unit] if CLASS_ROLES.get(cls) != category}
        # Contexts with no reflection use their own VMT destructor/overrides
        # and a second class-specific native witness such as allocation code.
        declarations = {at for cls, at in declared[unit] if cls == name}
        explicit_ctor = [(at, site) for at in sorted(declarations)
                         if idr[at][2] == 'Create' and (site := constructor_use(image, vmt, at))]
        if unrelated:
            continue
        if explicit_ctor and class_slots[vmt]:
            at, site = explicit_ctor[0]
            slot, _ = min(class_slots[vmt])
            units[unit] = (category,
                           f'{name} allocation at {site:#x} to {at:#x} and lifecycle VMT slot at {slot:#x}')
        elif vmt_entries and len(vmt_entries | declarations) >= 2:
            links = sorted(vmt_entries | declarations)
            units[unit] = (category, f'{name} VMT at {vmt:#x}, linked to {unit} by {links[0]:#x} and {links[1]:#x}')
    result = {}
    for address in sorted(bodies):
        row = image.row(address)
        if row[5] != SCHEMA['unknown'][0]:
            continue
        unit = idr.get(address, ('',))[0]
        evidence = list(direct.get(address, ()))
        if unit in units:
            evidence.append(units[unit])
        if evidence and len({category for category, _ in evidence}) == 1:
            result[address] = evidence[0]
    return result, units, special


FP = re.compile(r'^(?:f(?:add|sub|mul|div|sqrt|scale|sin|cos|ptan|patan|yl2x|2xm1)'
                r'|pf(?:add|sub|mul|acc|rcp|rsqrt|min|max)'
                r'|(?:add|sub|mul|div|sqrt|rsqrt|rcp|dot)(?:sd|ss|pd|ps))')
FP_ACCESS = re.compile(r'^(?:fld|fst|fcom|fucom|fist|fild|ftst|fabs|fchs)')


def vector_adapters(image):
    # Exact operations on a three-element vector and the same four-vector
    # coordinate transform, needed as witnesses in larger numeric kernels.
    for address, operations in (
            (0x4A2188, [('mov', f'edx, dword ptr [ebp + {offset}]') for offset in ('0x10', '0xc', '8')]),
            (0x4A21B4, [('mov', 'ecx, dword ptr [edx]'), ('mov', 'ecx, dword ptr [edx + 4]'),
                        ('mov', 'edx, dword ptr [edx + 8]')]),
            (0x50E6D4, [('mov', 'ecx, 0xc'), ('rep movsd', 'dword ptr es:[edi], dword ptr [esi]'),
                        ('mov', 'ecx, 4'), ('lea', 'eax, [edx + 4]'), ('add', 'eax, 0xc')])):
        span = image.span(address)
        if not span or span[0] != address or span[2] != address:
            continue
        code = {(ins.mnemonic, ins.op_str) for ins in image.instructions(*span[:2])}
        if set(operations) <= code:
            yield address


def installed_domains(installed):
    result = {}
    for va, row in installed.items():
        if row.get('kind') != 'installed_pascal':
            continue
        folder = row.get('source_directory') or ''
        name = row.get('name') or ''
        category = None
        if folder in ('pascal-fast-script-98t', 'pascal-fast-script-98u') and name.startswith(
                ('TObjectSelection98.', 'TSelectionQueries98.')):
            category = 'game_ui_tools'
        elif folder == 'pascal-script-map-81' and name.startswith('TMapProfileCatalogView.'):
            category = 'persistence'
        elif folder == 'pascal-script-services-91':
            if name in ('MatrixEuler', 'PlanarAngle91', 'DirectionBetween91', 'VectorPlanarAngle91',
                        'SameTrackPosition91', 'LaunchAngle91', 'ArrowSpeedFromAngle91'):
                category = 'math_containers'
            elif name.startswith(('TGridAlgorithms91.', 'TGridSortFrame91.', 'TGridLayout91.',
                                  'TGridFill91.', 'TGridLifecycle91.', 'TSpatialGrid91.', 'TSpatialBounds91.')):
                category = 'world_navigation'
            elif name.startswith(('TGroupState91.', 'TActorState91.', 'TStateMachine91.')):
                category = 'gameplay'
        if category:
            result[va] = (category, f'Installed typed source {name} in {folder}')
    return result


def math_domains(image, idr, bodies, installed, installed_roles):
    """Accept numeric kernels individually in the mixed math/geometry units."""
    targets = {va for va, row in installed.items() if row.get('kind') == 'installed_pascal'
               and (row.get('source_directory') or '').startswith(
                   ('pascal-coverage-math', 'pascal-math-transform', 'pascal-glscene-math'))}
    targets.update(va for va, parts in idr.items() if parts[0].lower() in ('math', 'oswvectorgeometry'))
    targets.update(va for va, parts in idr.items()
                   if len(parts) == 2 and parts[0] == 'system' and parts[1] in ('@SIN', '@COS'))
    targets.update(va for va, (category, _) in installed_roles.items() if category == 'math_containers')
    targets.update(vector_adapters(image))
    waiting = {}
    for address, instructions in bodies.items():
        if idr.get(address, ('',))[0] not in ('_Unit87', '_Unit102', '_Unit117') or not instructions:
            continue
        refs, fp, fp_access = set(), Counter(), Counter()
        addresses = {ins.address for ins in instructions}
        for ins in instructions:
            if ins.group(capstone.CS_GRP_CALL):
                if not (callee := call_target(ins)):
                    break
                refs.add(callee)
            elif ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_BRANCH_RELATIVE):
                if (not ins.operands or ins.operands[0].type != X86_OP_IMM
                        or ins.operands[0].imm not in addresses):
                    break
            if (ins.group(capstone.CS_GRP_INT) or ins.group(capstone.CS_GRP_IRET)
                    or ins.mnemonic in ('in', 'out', 'hlt', 'sysenter')):
                break
            if any(op.type == X86_OP_MEM and ((op.mem.segment and bytes(ins.bytes) not in (b'\xa5', b'\xf3\xa5'))
                       or (not op.mem.base and op.access & capstone.CS_AC_WRITE)) for op in ins.operands):
                break
            if FP.match(ins.mnemonic):
                fp[ins.mnemonic] += 1
            elif FP_ACCESS.match(ins.mnemonic):
                fp_access[ins.mnemonic] += 1
        else:
            if sum(fp.values()) >= 2 or (refs and sum(fp_access.values()) >= 3) or (len(refs) >= 2 and fp):
                waiting[address] = (refs, fp or fp_access)
    result = {va: ('math_containers', 'Verified three-component coordinate/array adapter')
              for va in vector_adapters(image) if image.row(va)[5] == SCHEMA['unknown'][0]}
    while ready := sorted(va for va, (refs, _) in waiting.items() if refs <= targets):
        for va in ready:
            refs, fp = waiting.pop(va)
            names = ', '.join(f'{name}×{count}' for name, count in fp.most_common(3))
            refs_text = ', '.join(f'{target:#x}' for target in sorted(refs)[:3])
            label = f'Numeric kernel ({names})' + (f', numeric callees {refs_text}' if refs else '')
            result[va] = ('math_containers', label)
        targets.update(ready)
    return result
