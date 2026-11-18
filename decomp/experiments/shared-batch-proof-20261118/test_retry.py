"""Exercise two independent binding repairs on the producer's existing carrier."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

import retry
from run import HERE, RECIPE, ROOT, check_pins, digest, read, require, save


def exercise(run_id, receipt_sha):
    root = ROOT/'.local/shared-batch-proof'/run_id
    receipt = read(retry.checked_file(root/'run.json',receipt_sha))
    def invoke(scenario, symbol, binding, expected_error=None, pin=receipt_sha):
        args = [sys.executable,str(HERE/'retry.py'),run_id,'--receipt',pin,'--scenario',scenario,
                '--body',symbol,'--binding',binding]
        result = subprocess.run(args,capture_output=True,text=True)
        if expected_error:
            require(result.returncode!=0 and expected_error in result.stderr, result.stderr or result.stdout)
            return
        require(result.returncode==0,result.stderr or result.stdout)
        return Path(json.loads(result.stdout)['summary'])

    cases = [('missing','Forms.HintGetMsgHook','Windows.CallNextHookEx',65),
             ('missing-2','Graphics.InitScreenLogPixels','Windows.GetDeviceCaps',53)]
    results = []
    for scenario,symbol,binding,size in cases:
        previous = read(root/scenario/'summary.json')
        originals = [root/'run.json',root/scenario/'summary.json',
                     *(root/scenario/b['evidence'] for b in previous['bodies'].values()),
                     *(root/n for n in receipt['artifacts'])]
        before = [(digest(p),p.stat().st_mtime_ns) for p in originals]
        path = invoke(scenario,symbol,binding)
        report = read(path)
        require(before==[(digest(p),p.stat().st_mtime_ns) for p in originals],'Producer output was modified')
        require(report['verified_symbols']==[symbol] and not report['compiler_launches'] and
                not report['blocked_process_attempts'], 'Unexpected body or compiler execution')
        require((report['status'],report['passed'],report['proved_bytes'])==('passed',6,504),'Incomplete retry')
        require(report['artifacts']==receipt['artifacts'] and report['producer_receipt_sha256']==receipt_sha,
                'Different carrier or receipt')
        for name,b in report['bodies'].items():
            origin = (path.parent/b['origin']/b['evidence']).resolve()
            require(digest(origin)==b['sha256'],'Broken evidence link')
            if name==symbol:
                require(b['status']=='passed' and b['bytes']==size and origin.parent==path.parent and
                        previous['bodies'][name]['status']=='failed','Missing fresh proof')
            else:
                require(origin==root/scenario/previous['bodies'][name]['evidence'] and
                        b['sha256']==previous['bodies'][name]['sha256'],'Sibling proof was regenerated')
        results.append(dict(scenario=scenario,symbol=symbol,binding=binding,rechecked_bytes=size,
                            retained_bodies=5,retained_bytes=504-size,summary_sha256=digest(path),
                            **{k:report[k] for k in ('compiler_launches','blocked_process_attempts','proved_bytes',
                                'verified_symbols','preparation_seconds','witness_seconds','body_check_seconds',
                                'final_audit_seconds','seconds')}))

    invoke('missing',cases[0][1],'Windows.GetDC','Binding differs')
    invoke('missing',cases[1][1],cases[1][2],'no repairable binding')
    invoke('missing',cases[0][1],cases[0][2],'Saved input changed',pin='0'*64)
    # Corrupt isolated copies of each actual artifact separately and exercise the
    # same hash check used on restore. Keep the original carrier and proofs intact.
    from carrier_context import compilation_context
    from evidence import v
    with tempfile.TemporaryDirectory(dir=ROOT/'.local') as temp:
        scratch = Path(temp)
        shutil.copytree(root/'missing',scratch/'missing')
        with (scratch/'missing'/'Forms.HookHintHooks.proof.json').open('ab') as stream:
            stream.write(b' ')
        try:
            retry.check_previous(scratch,'missing',receipt,check_pins(read(RECIPE)))
        except ValueError as exc:
            require('Saved input changed' in str(exc) and 'Forms.HookHintHooks.proof.json' in str(exc), str(exc))
        else:
            raise AssertionError('Changed sibling proof accepted')
        for ext in ('.dll','.map'):
            name, = [p for p in receipt['artifacts'] if p.endswith(ext)]
            dest = scratch/name
            dest.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(root/name,dest)
            with dest.open('r+b') as stream:
                first = stream.read(1)
                stream.seek(0)
                stream.write(bytes([first[0]^1]))
            try:
                retry.check_artifacts(scratch,{name:receipt['artifacts'][name]})
            except ValueError as exc:
                require('Saved input changed' in str(exc),str(exc))
            else:
                raise AssertionError('Damaged '+ext+' accepted')
        shutil.copytree(ROOT/'decomp/recovered'/v.UNIT,scratch/v.UNIT,dirs_exist_ok=True)
        with (scratch/v.UNIT/'Forms.pas').open('ab') as stream:
            stream.write(b'\r\n')
        try:
            compilation_context(scratch,{}, {})
        except ValueError as exc:
            require('source trees differ' in str(exc),str(exc))
        else:
            raise AssertionError('Changed Pascal accepted')
    return dict(producer_receipt_sha256=receipt_sha, artifacts=receipt['artifacts'],
                initial_compiler_launches=len(receipt['compiler_launches']), initial_seconds=receipt['seconds'],
                initial_compiler_seconds=receipt['compiler_seconds'],repairs=results,source_credit=0,
                refusals=['wrong MAP symbol','already passed body','changed receipt','changed sibling proof',
                          'changed DLL','changed MAP','changed Pascal'])


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('run_id')
    parser.add_argument('--receipt',required=True)
    parser.add_argument('--save-report',type=Path)
    args = parser.parse_args()
    result = exercise(args.run_id,args.receipt)
    if args.save_report:
        save(args.save_report,result)
    print(json.dumps(result,indent=2))
