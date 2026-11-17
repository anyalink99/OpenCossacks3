"""Early metadata/pin checks and an actual deep relative-unit D7 smoke compile."""
import json
from pathlib import Path
import subprocess
import uuid

from common import ROOT, ENC, command, legacy, load, p, require, sha


def inherited(previous, current):
    raw = legacy.INHERITED.read_bytes()
    require(sha(raw) == legacy.INHERITED_SHA256, 'Inherited inventory changed')
    additions = {}
    for name, identity in json.loads(raw)['files'].items():
        if name not in previous:
            require(current.get(name) == identity, 'Inherited auxiliary input changed: ' + name)
            additions[name] = identity
        # Once published, it is an ordinary historical input. The unchanged
        # original tree comparison protects its base identity, without an exemption.
    return additions


legacy.inherited_additions = inherited


def jpeg_outputs(root):
    directory = Path(root) / 'decomp/recovered/pascal-fast-script-98aa'
    for name in ['JConsts.dcu', 'jpeg.dcu', 'ScriptProbe98aa.drc']:
        require(not (directory / name).exists(),
                'Generated JPEG output in source checkout; use a clean owned snapshot: ' + name)


def compiler_smoke(root, state, timings):
    import pefile
    root = Path(root)
    config = json.loads((root / 'decomp/recovered/project.json').read_bytes())['pascal']
    project = state / 'smokes' / ('long-root-' + 'x'*64) / uuid.uuid4().hex
    source = project / 'data' / 'variant'
    units = project / 'units'
    source.mkdir(parents=True)
    units.mkdir()
    (source / 'build').mkdir()
    (project / 'project.json').write_bytes(b'{}')  # Transport topology anchor only.
    (units / 'SmokeUnit.pas').write_bytes(b'unit SmokeUnit; interface\nfunction Value:Integer;\nimplementation\nfunction Value:Integer;begin Result:=61;end;\nend.\n')
    entry = source / 'ProcessSmoke.dpr'
    entry.write_bytes(b"library ProcessSmoke;\nuses SmokeUnit in '..\\..\\units\\SmokeUnit.pas';\nfunction Keep:Integer;begin Result:=Value;end;\nexports Keep;begin end.\n")
    compiler = root / 'decomp/recovered' / config['compiler']
    library = root / 'decomp/recovered' / config['library_directory']
    require(sha(compiler.read_bytes()) == config['compiler_sha256'], 'Smoke compiler changed')
    transport = load('_process123_smoke_transport', root / 'decomp/experiments/validation-catalog-122/compiler_paths.py')
    args = [str(compiler), '-B', '-Q', '-GD', '-Ebuild', '-Nbuild',
            '-U' + str(library) + ';' + str(units), '-I' + str(units), '-R' + str(units),
            '-$O+', '-$R-', '-$Q-', '-$B-', '-$C-', entry.name]
    common = Path(p.git('rev-parse', '--path-format=absolute', '--git-common-dir', root=root).decode().strip()).parent
    with timings.span('deep_relative_dcc_smoke'):
        with transport.aliases(args, source, root, common) as (changed, cwd):
            require((Path(cwd) / '..' / '..' / 'units/SmokeUnit.pas').resolve() == units / 'SmokeUnit.pas',
                    'Smoke relative source identity changed')
            completed = subprocess.run(changed, cwd=cwd, capture_output=True, timeout=30)
    (source / 'build/compiler.log').write_bytes(completed.stdout + completed.stderr)
    require(completed.returncode == 0, 'Deep relative DCC smoke failed: ' + str(source / 'build/compiler.log'))
    image = source / 'build/ProcessSmoke.dll'
    pe = pefile.PE(data=image.read_bytes())
    require(pe.FILE_HEADER.Machine == 0x14c and (source / 'build/ProcessSmoke.map').is_file(), 'Invalid smoke artifacts')
    return dict(passed=True, compiler_sha256=config['compiler_sha256'],
                image_sha256=sha(image.read_bytes()), directory=str(project), source_credit=0,
                long_source_path=len(str(source)), relative_units_preserved=True)


def run(root, base, head, state, timings, smoke=True):
    with timings.span('metadata_and_pins_preflight'):
        audit = legacy.audit(root, base, head)
        jpeg_outputs(root)
    result = dict(audit=audit, source_credit=0)
    if smoke:
        result['compiler_smoke'] = compiler_smoke(root, state, timings)
    return result
