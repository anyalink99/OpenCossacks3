"""Compile the internal capture backend, inspect PE/MAP; NEVER load/run the DLL."""
import hashlib
import json
import shutil
import sys
from pathlib import Path

import capstone
import pefile

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from fixed_image import compile_pascal


def main():
    recovered = ROOT / 'decomp/recovered'
    layer = recovered / 'project-manifest/layers/0247-pascal-script-diagnostics.json'
    settings = json.loads(layer.read_bytes())
    for name in ('compiler_support', 'libraries'):
        reference = settings[name]
        raw = (recovered / reference['path']).read_bytes()
        assert hashlib.sha256(raw).hexdigest() == reference['sha256'], 'Changed toolchain list'
        settings[name] = json.loads(raw)
    for key in ('compiler', 'library_directory'):
        settings[key] = str(recovered / settings[key])
    for key in ('compiler_support', 'libraries'):
        for row in settings[key]: row['path'] = str(recovered / row['path'])
    output = ROOT / '.local/diagnostics-capture-static'
    source = output / 'pascal'
    source.mkdir(parents=True, exist_ok=True)
    for name in ('CaptureCore.pas', 'CaptureCoreProbe.dpr'):
        shutil.copyfile(Path(__file__).parent / name, source / name)
    shutil.copyfile(ROOT / 'decomp/diagnostics/contracts/DiagnosticsABI.pas', source / 'DiagnosticsABI.pas')
    settings.update(source_directory='pascal', entry_point='CaptureCoreProbe.dpr',
                    output_image='CaptureCoreProbe.dll', unit_directories=[])
    compile_pascal(output, settings)
    dll = source / 'build/CaptureCoreProbe.dll'
    image = pefile.PE(str(dll))
    assert image.FILE_HEADER.Machine == 0x14c and image.OPTIONAL_HEADER.Magic == 0x10b
    exports = {symbol.name.decode(): symbol.address for symbol in image.DIRECTORY_ENTRY_EXPORT.symbols}
    required = {'CoreConfigure', 'CoreCapture', 'CoreDrain', 'CoreStop', 'CoreDropped',
                'CaptureDescriptorSize', 'ContextPointerOffset', 'SequenceHighOffset',
                'ContextPrefixSize', 'ContextEipOffset'}
    assert set(exports) == required
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    probes = {}
    for name in ('CaptureDescriptorSize', 'ContextPointerOffset', 'SequenceHighOffset',
                 'ContextPrefixSize', 'ContextEipOffset'):
        address = image.OPTIONAL_HEADER.ImageBase + exports[name]
        instructions = []
        for ins in decoder.disasm(image.get_data(exports[name], 64), address):
            instructions.append(dict(va=ins.address, bytes=ins.bytes.hex(), op=ins.mnemonic, args=ins.op_str))
            if ins.mnemonic == 'ret': break
        probes[name] = instructions
    # Strict static layout witnesses; no execution/emulation of the compiled probes.
    for name, value in (('CaptureDescriptorSize', 116), ('ContextPrefixSize', 204)):
        assert [(i['op'], i['args']) for i in probes[name]] == [('mov', f'eax, 0x{value:x}'), ('ret', '')]
    for name, offset in (('ContextPointerOffset', 88), ('SequenceHighOffset', 112), ('ContextEipOffset', 184)):
        rows = probes[name]
        assert any(i['op'] == 'lea' and i['args'] == f'eax, [esp + 0x{offset:x}]' for i in rows)
        assert any(i['op'] == 'mov' and i['args'] == 'edx, esp' for i in rows)
        assert any(i['op'] == 'sub' and i['args'] == 'eax, edx' for i in rows)
        assert rows[-1]['op'] == 'ret'
    report = dict(scope='compile and static PE inspection only; no native execution',
                  compiler_sha256=settings['compiler_sha256'], dll_sha256=hashlib.sha256(dll.read_bytes()).hexdigest(),
                  exports=exports, layout_probes=probes,
                  source_hashes={p.name: hashlib.sha256(p.read_bytes()).hexdigest()
                                 for p in source.iterdir() if p.suffix.lower() in ('.pas', '.dpr')})
    (output / 'report.json').write_text(json.dumps(report, indent=2)+'\n', encoding='utf-8')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
