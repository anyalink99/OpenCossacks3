"""Fresh full baseline/focal-weight EXEs and owned Pascal managed-data fixture."""
import argparse,json,re,shutil,subprocess,sys,tempfile
from pathlib import Path

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
from camera_workflow import initialize,build
from fixed_image import compile_pascal,write_json,TARGET
from address_link import sha
import ghidra_rpc_pilot as pilot

SOURCE='pascal-camera-presets/CameraPresets.pas'
OLD='A^.Camera^.TargetFocalLength:=Value^.FocalLength;'
NEW='A^.Camera^.TargetFocalLength:=Value^.FocalLength*(0.5);'
ARCHIVE_FILES=('CameraPresets.pas','Pilot.dll','Pilot.map','compiler.log','camera-edit-report.json')

def archive_integrity(folder=OUT):
    """Check byte-pinned archived inputs before spending time on fresh builds."""
    evidence=folder/'evidence'
    hashes=json.loads((evidence/'sha256.json').read_text())
    if set(hashes)!=set(ARCHIVE_FILES):raise ValueError('Managed archive file set changed')
    for name,expected in hashes.items():
        if sha((evidence/name).read_bytes())!=expected:raise ValueError('Managed archive hash changed: '+name)
    report=json.loads((folder/'verification-report.json').read_text())
    if hashes['CameraPresets.pas']!=report['fixtures']['weighted']['source_sha256']:
        raise ValueError('Managed archive source does not match the verified fixture source')
    return {'status':'passed','files':len(hashes)}

def fixture(project,folder,expected):
    source=(project/SOURCE).read_text(encoding='utf-8')
    boundaries={
        'GetAbsolutePosition':'Result:=A^.Transform^.Vector;',
        'SetAbsolutePosition':'A^.Transform^.Vector:=Value;',
        'SetTransformVector':'A^.Vector:=Value;',
        'SetFocalLength':'A^.FocalLength:=Value;',
        'StartCameraMovement':'A^.Moving:=Value;',
        'ApplyCameraView':'A^.FocalLength:=Value^.FocalLength;Result:=True;',
    }
    for name,body in boundaries.items():
        pattern=r'((?:function|procedure) '+re.escape(name)+r'[^\n]*?;)\s*begin[^\n]*?end;'
        source,count=re.subn(pattern,lambda m:m[1]+'begin '+body+'end;',source)
        if count!=1:raise ValueError(('fixture boundary changed',name,count))
    directory=folder/'fixture';directory.mkdir(parents=True)
    (directory/'CameraPresets.pas').write_text(source,encoding='utf-8')
    driver=(OUT/'ManagedTests.dpr').read_text(encoding='utf-8').replace('EXPECTED_WEIGHT','('+str(float(expected))+')')
    (directory/'Pilot.dpr').write_text(driver,encoding='utf-8')
    _,_,manifest,_=pilot.inputs()
    settings=pilot.settings_for(manifest,'fixture');settings['output_image']='Pilot.exe'
    compile_pascal(folder,settings)
    executable=directory/'build/Pilot.exe'
    run=subprocess.run([str(executable)],capture_output=True,text=True,timeout=15)
    if run.returncode:raise RuntimeError(run.stdout+run.stderr)
    result=json.loads(run.stdout)
    if result['status']!='passed' or result['checks']!=702:raise ValueError(result)
    return {'result':result,'source_sha256':sha((project/SOURCE).read_bytes()),
            'fixture_source_sha256':sha((directory/'CameraPresets.pas').read_bytes()),
            'fixture_executable_sha256':sha(executable.read_bytes()),'mocked_boundaries':list(boundaries)}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archive',action='store_true',help='Create the initial reviewed evidence archive once')
    options=parser.parse_args()
    if options.archive and (OUT/'evidence').exists():raise ValueError('Existing evidence is frozen; use default fresh verification')
    if not options.archive:archive_integrity()
    local=ROOT/'.local';local.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='camera-managed-',dir=local)as temporary:
        folder=Path(temporary);baseline=folder/'baseline';edited=folder/'weighted'
        initialize(baseline);original=build(baseline)
        if original['sha256']!=TARGET or not original['whole_file_byte_exact']:raise ValueError('baseline changed')
        initialize(edited)
        path=edited/SOURCE;source=path.read_text(encoding='utf-8')
        if source.count(OLD)!=1:raise ValueError('focal recipe changed')
        path.write_text(source.replace(OLD,NEW),encoding='utf-8')
        changed=build(edited)
        if len(changed['changed_bodies'])!=1 or changed['changed_bodies'][0]['name']!='PresetApply':raise ValueError(changed)
        placement=json.loads((edited/'build/camera-edit-report.json').read_text())
        transaction=placement['placements'][0]['managed_edit_contract']
        if transaction['kind']!='preset_apply_focal_weight' or transaction['weight']!='0.5':raise ValueError(transaction)
        fixtures={'baseline':fixture(baseline,folder/'baseline-tests',1),
                  'weighted':fixture(edited,folder/'weighted-tests',0.5)}
        # Store complete placement, unchanged proofs, MAP and compiler product;
        # generated EXEs are reproducible and need not be duplicated in Git.
        if options.archive:
            evidence=OUT/'evidence';evidence.mkdir()
            for name in ('Pilot.dll','Pilot.map','compiler.log'):
                candidate=edited/'pascal-camera-presets/build'/name
                shutil.copyfile(candidate,evidence/name)
            shutil.copyfile(path,evidence/'CameraPresets.pas')
            write_json(evidence/'camera-edit-report.json',placement)
        report={'status':'passed','baseline_sha256':original['sha256'],'weighted_sha256':changed['sha256'],
                'changed_bodies':changed['changed_bodies'],'unchanged_bodies':changed['unchanged_bodies'],
                'managed_edit_contract':transaction,'fixtures':fixtures,'runtime_tested':False,
                'scope':'Full mixed EXEs plus compiled owned Pascal fixtures with real Delphi string/record lifetime; no game process or natural frames.'}
        if options.archive:
            write_json(OUT/'verification-report.json',report)
            write_json(evidence/'sha256.json',{name:sha((evidence/name).read_bytes())for name in ARCHIVE_FILES})
            archive_integrity()
        elif (OUT/'verification-report.json').exists():
            expected=json.loads((OUT/'verification-report.json').read_text())
            for key in ('baseline_sha256','weighted_sha256','changed_bodies','unchanged_bodies','managed_edit_contract'):
                if expected[key]!=report[key]:raise ValueError(('frozen managed evidence changed',key))
        write_json(local/'camera-managed-verification.json',report)
        print(json.dumps(report,indent=2))
        return report

if __name__=='__main__':main()
