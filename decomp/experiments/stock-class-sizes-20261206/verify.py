"""Derive InstanceSize from the two accepted full RTL unit compilations."""
import argparse
import json
import sys

import physical
from physical import BASE, HERE, ROOT, load, producer as p


def derive():
    second = HERE.parent / 'interface-thunk-witness-2-20261204'
    third = HERE.parent / 'interface-thunk-witness-3-20261204'
    rtl = load('_size_system', second / 'witness.py')
    variants = load('_size_variants', third / 'witness.py')
    settings = json.loads((second / 'layers.json').read_bytes())['pascal-system-source']
    manifest = json.loads(p.read(p.REC + 'project.json'))
    p.require(rtl.installed_settings(manifest, 'pascal-system-source') == settings, 'System settings changed')
    functions = [f for layer in [manifest['pascal'], *manifest['pascal_layers']] for f in layer['functions']]
    accepted = json.loads(p.read('recovery/accepted.json'))['functions']
    native = rtl.dsc.Image(p.read('decomp/game/cossacks.exe'))
    result = []
    for guide, directory, name in ((rtl, second, 'TInterfacedObject'), (variants, third, 'TCustomVariantType')):
        cls, = [c for c in json.loads((directory / 'declarations.json').read_bytes())['classes']
                if c['class'] == name]
        if guide is rtl:
            data = rtl.compile_system(settings, cls['layout']['system'])
        else:
            data = variants.compile_stock(cls['layout']['stock'], p.read, [name])
        image = rtl.dsc.Image(data)
        vmt = guide.layout_vmt(image, name)
        native_vmt = int(cls['vmt'], 16)
        p.require(guide.layout_vmt(native, name) == native_vmt, 'Native VMT owner differs')
        # Check the whole interface layout that independently placed this class.
        guide.layout_gate(native, native_vmt, image, vmt, name, True)
        values = [r for r in rtl.dsc.vmt_layout(image, vmt)[2] if r[0] == 'instance_size']
        (role, delta, kind, value, width), = values
        p.require((delta, kind, width) == (-40, 'u4', 4), 'InstanceSize layout differs')
        offset = native.off(native_vmt + delta, width)
        p.require(native.u(native_vmt + delta) == value, 'Compiled instance size differs for ' + name)
        p.require(all(f['file_offset'] + f['size'] <= offset or offset + width <= f['file_offset']
                      for f in functions), 'InstanceSize overlaps an installed function')
        p.require(all(hi <= native_vmt + delta or native_vmt + delta + width <= lo
                      for f in accepted for lo, hi in f['ranges']), 'InstanceSize overlaps accepted source')
        result.append(dict(symbol=cls['real_unit'] + '.' + name + '.' + role,
                           va=native_vmt + delta, offset=offset, size=value))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--discover', action='store_true')
    args = parser.parse_args()
    result = derive()
    if args.discover:
        print(json.dumps(result))
        return
    p.require(result == json.loads((HERE / 'selection.json').read_bytes()), 'Different fresh declarations')
    # Reuse the same poisoned assembly and physical-row checks as other typed fields.
    sys.path.insert(0, str(ROOT / 'tools'))
    sys.modules['producer'] = p
    verifier = load('_stock_size_install', BASE / 'verify.py')
    verifier.owners = physical.owners
    verifier.main(args.install)


if __name__ == '__main__':
    main()
