"""Attribute bounded code using linked class identity and named native units."""
from collections import defaultdict
import re

from build import IDR_CLASS_CATEGORIES, SCHEMA, classify_unit


IDR_ROW = re.compile(r'^\s*0001:([0-9A-Fa-f]+)\s+(\S+)_([0-9A-Fa-f]{8})\s*$', re.M)
ANONYMOUS_UNIT = re.compile(r'_Unit\d+\Z')
CLASS_CATEGORIES = {
    **IDR_CLASS_CATEGORIES,
    'TXGlobalParams': 'world_navigation', 'TXPatternCollection': 'world_navigation',
    'TXCollisionMask': 'world_navigation', 'TXCollisionInterface': 'world_navigation',
    'TXCollisionInertia': 'world_navigation', 'TXWallConstructor': 'world_navigation',
    'TXTrackPoint': 'gameplay', 'TXRecordManager': 'persistence',
    'TXColorTable': 'render_assets', 'TXColorTableInterface': 'render_assets',
    'TXStaticColorTables': 'render_assets', 'TXAnimationCyclesList': 'render_assets',
    'TXAnimationController': 'render_assets', 'TXAnimationCycleItem': 'render_assets',
    'TXBaseState': 'gameplay', 'TXStateMachine': 'gameplay',
    'TXStateMachineArgs': 'gameplay', 'TXStateMachineStack': 'gameplay',
    'TXDWSState': 'script_tools', 'TXLanClientInfoBase': 'network',
    'TXLanServerInfoBase': 'network', 'TSendDataThread': 'network',
    'TDSCompileProgInfo': 'script_compiler', 'TDSCompilerFuncCall': 'script_compiler',
    'TDSUnit': 'script_compiler', 'TDSWatcher': 'script_compiler',
    'TX64_InstrStream': 'script_compiler', 'TX64_Linker': 'script_compiler',
    'TX64_LinkerProg': 'script_compiler', 'TRegExpr': 'math_containers',
    'TOSWModLib': 'persistence', 'TOSWModLibrary': 'persistence', 'TOSWModDat': 'persistence',
}

# These named units have a directly observed role distinct from a generic
# prefix rule or are named game subsystems outside the historical rules.
UNIT_CATEGORIES = {
    'XColorTable': 'render_assets', 'XShaderLOD': 'render_assets',
    'OSWMod': 'persistence', 'XLocaleTable': 'game_ui_tools',
    'XUserProfile': 'persistence', 'XWideTable': 'math_containers',
    'XDateTimeManager': 'gameplay', 'XSeason': 'gameplay',
    'XProject': 'gameplay', 'XArmiesViewer': 'game_ui_tools',
}
MIXED_UNITS = {'XResource', 'XManager', 'XProperty'}
EXACT_CLASS_EXTENSIONS = {
    'TXPattern': 'world_navigation',
    'TXCollisionMeshProperty': 'world_navigation',
    'TXSelectionBrush': 'game_ui_tools',
    'TDDSImage32': 'render_assets',
}

SOURCE_CATEGORIES = {
    'pascal-3ds-support': 'render_assets',
    'pascal-com-activation-20261120': 'rtl_vcl',
    'pascal-script-diagnostics': 'script_compiler',
    'pascal-fast-script-98p': 'world_navigation',
    'pascal-fast-script-98q': 'world_navigation',
    'pascal-fast-script-98r': 'world_navigation',
    'pascal-fast-script-98s': 'world_navigation',
    'pascal-fast-script-98w': 'world_navigation',
    'pascal-fast-script-98y': 'world_navigation',
    'pascal-fast-script-98z': 'world_navigation',
}


def exact_idr(text):
    return {int(va, 16): tuple(label.split('.')) for offset, label, va in IDR_ROW.findall(text)
            if 0x401000 + int(offset, 16) == int(va, 16)}


def unit_category(unit, prior):
    if unit in MIXED_UNITS or not unit:
        return 'unknown'
    return UNIT_CATEGORIES.get(unit) or classify_unit(unit, prior)


def source_group(row):
    folder = row.get('source_directory') or ''
    if folder.startswith(('pascal-fast-rtl-', 'pascal-fast-vcl-', 'pascal-fast-tnt-')):
        return 'rtl_vcl', folder
    if folder == 'pascal-coverage-math' or folder.startswith('pascal-coverage-math/'):
        return 'math_containers', folder
    group = SOURCE_CATEGORIES.get(folder)
    if group:
        return group, folder
    symbol = row.get('name') or ''
    if folder == 'pascal-script-map-81':
        if symbol.startswith('TMapRegionView.'):
            return 'ai_region', folder
        if symbol.startswith(('TMapHeightValuesView.', 'TMapGridView.', 'TMapProfileCatalogView.')):
            return 'world_navigation', folder
    return None


def class_context(image, metadata, type_records):
    units_by_vmt = defaultdict(set)
    for lo, _, label, _ in type_records:
        if not label.endswith(' [tk=7]'):
            continue
        _, typed = image.short_string(lo + 5)
        vmt = image.relocations[typed]
        unit, _ = image.short_string(typed + 10)
        units_by_vmt[vmt].add(unit.decode())
    classes = defaultdict(set)
    class_records = {}
    slot_classes = defaultdict(set)
    for cls in metadata['classes']:
        vmt, name = cls['vmt'], cls['name']
        if image.relocations.get(vmt - 76) != vmt:
            continue
        pointer = image.relocations.get(vmt - 44)
        if not pointer:
            continue
        try:
            actual, _ = image.short_string(pointer)
        except ValueError:
            continue
        if actual != name.encode('ascii'):
            continue
        class_records[vmt] = cls
        if cls['unit']:
            units_by_vmt[vmt].add(cls['unit'])
        classes[name].add(vmt)
    for vmt, cls in class_records.items():
        for method in cls['virtual_methods']:
            offset, target = method['offset'], method['address']
            if image.relocations.get(vmt + offset) != target:
                continue
            parent = cls['parent']
            if parent and image.relocations.get(parent + offset) == target:
                continue  # A reused slot proves ancestry, not implementation in this class.
            slot_classes[target].add((vmt, vmt + offset))
    return classes, class_records, units_by_vmt, slot_classes


def evidence_for_class(name, classes, units_by_vmt, prior, extra=False):
    vmts = classes.get(name, ())
    if len(vmts) != 1:
        return None
    vmt = next(iter(vmts))
    units = units_by_vmt[vmt]
    if len(units) > 1:
        return None
    unit = next(iter(units), None)
    category = ((EXACT_CLASS_EXTENSIONS.get(name) if extra else None)
                or CLASS_CATEGORIES.get(name) or unit_category(unit, prior))
    if category != 'unknown':
        return category, unit, vmt


def unit_aliases(idr, classes, units_by_vmt, prior, overrides=None, stock_sources=None):
    members = defaultdict(lambda: defaultdict(set))
    for va, parts in idr.items():
        if ANONYMOUS_UNIT.fullmatch(parts[0]) and len(parts) >= 3 and parts[1] in classes:
            members[parts[0]][parts[1]].add(va)
    slotted = defaultdict(set)
    if overrides is not None:
        for va, names in overrides.items():
            if va in idr and ANONYMOUS_UNIT.fullmatch(unit := idr[va][0]):
                for name in names:
                    members[unit][name].add(va)
                    slotted[unit].add((va, name))
    clean = {}
    for name, group in members.items():
        anchors = [(cls, evidence_for_class(cls, classes, units_by_vmt, prior, overrides is not None))
                   for cls in sorted(group)]
        if any(not row for _, row in anchors) or sum(map(len, group.values())) < 2:
            continue
        categories = {row[0] for _, row in anchors}
        real_units = {row[1] for _, row in anchors if row[1]}
        if len(categories) != 1 or len(real_units) > 1 or real_units & MIXED_UNITS:
            continue
        # Prefer resolved RTTI unit names. Otherwise require several class
        # anchors, or one class from a library family known by its native name.
        if (not real_units and len(group) == 1 and not slotted[name]
                and not next(iter(group)).startswith(('TDS', 'TX64_'))):
            continue
        clean[name] = (categories.pop(), sorted(real_units), [cls for cls, _ in anchors])
    if stock_sources:
        for unit, anchors in stock_sources.items():
            if unit in members:
                continue  # A class family with unresolved evidence must not be bypassed.
            categories = {category for category, _, _ in anchors}
            if len(categories) == 1 and len(anchors) >= 3 and sum(b for _, b, _ in anchors) >= 512:
                clean[unit] = (categories.pop(), [], [name for _, _, name in anchors[:4]])
    return clean


def contextual_aliases(image, idr, prior, classes, class_records, units_by_vmt, slot_classes, installed):
    slots = {va: [class_records[vmt]['name'] for vmt, _ in rows]
             for va, rows in slot_classes.items()}
    stock_sources = defaultdict(list)
    for va, row in sorted(installed.items()):
        if (row.get('kind') == 'installed_pascal' and va in idr
                and ANONYMOUS_UNIT.fullmatch(unit := idr[va][0]) and (source := source_group(row))):
            stock_sources[unit].append((source[0], row['size'], row['name']))
    class_aliases = unit_aliases(idr, classes, units_by_vmt, prior, slots)
    aliases = unit_aliases(idr, classes, units_by_vmt, prior, slots, stock_sources)
    known_categories = defaultdict(set)
    for va, names in idr.items():
        row = image.row(va)
        if row and row[3] == va and row[5] != SCHEMA['unknown'][0]:
            known_categories[names[0]].add(row[5])
    return {unit: evidence for unit, evidence in aliases.items()
            if unit in class_aliases or known_categories[unit] <= {SCHEMA[evidence[0]][0]}}


def owner_attribution(image, idr, metadata, type_records, prior, installed, library, *, extra=False):
    classes, class_records, units_by_vmt, slot_classes = class_context(image, metadata, type_records)
    aliases = (contextual_aliases(image, idr, prior, classes, class_records, units_by_vmt, slot_classes, installed)
               if extra else unit_aliases(idr, classes, units_by_vmt, prior))
    stock = {int(item['address'], 16): item for kind in ('matches', 'identities') for item in library[kind]}
    owners = sorted({r[3] for r in image.rows if r[3] and r[4] == 'CODE'
                     and r[5] == SCHEMA['unknown'][0]})
    attributed = []
    for va in owners:
        symbol = idr.get(va, ())
        klass = symbol[1] if len(symbol) >= 3 else ''
        hints = []
        if va in stock:
            row = stock[va]
            category = unit_category(row['unit'], prior)
            if category != 'unknown':
                hints.append((category, 'Delphi library identity: ' + row['symbol']))
        exact = source_group(installed.get(va, {}))
        if exact:
            hints.append((exact[0], 'Installed layer: ' + exact[1]))
        declared = evidence_for_class(klass, classes, units_by_vmt, prior, extra)
        if declared:
            hints.append((declared[0], f'IDR method on {klass}, VMT {declared[2]:#x}'))
        slots = []
        for vmt, slot in sorted(slot_classes.get(va, ())):
            name = class_records[vmt]['name']
            found = evidence_for_class(name, classes, units_by_vmt, prior, extra)
            if found:
                slots.append((found[0], f'{name} at {slot:#x}'))
        if slots and len({row[0] for row in slots}) == 1:
            hints.append((slots[0][0], 'VMT overrides: ' + '; '.join(label for _, label in slots[:3])))
        if symbol:
            unit = symbol[0]
            if unit in aliases:
                group, resolved, anchors = aliases[unit]
                hints.append((group, 'IDR group ' + unit + ' (' + ', '.join(resolved or anchors) + ')'))
            elif unit in UNIT_CATEGORIES:
                hints.append((UNIT_CATEGORIES[unit], 'Named IDR unit: ' + unit))
        if hints and len({item[0] for item in hints}) == 1:
            attributed.append((va, hints[0][0], hints[0][1]))
    return attributed, aliases, slot_classes
