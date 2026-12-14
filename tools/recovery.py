#!/usr/bin/env python3
"""Contributor entry point: setup -> sync -> claim -> run -> validate -> publish."""
import argparse,json,os,subprocess,sys
from pathlib import Path
from recovery_coordination import Repository,Refusal,encoded,digest

def ledger(root,experiments=(),check=False,verifiers=(),full=False):
    root=Path(root).resolve();sys.path.insert(0,str(root/'decomp/toolchain/c3'))
    # Fast O(Delta) shard-only check (~0.5s vs 71.2s!) when recovery/anchor.json exists and no ledger/layer inputs changed.
    anchor_path=root/'recovery/anchor.json'
    if check and not full and not experiments and not verifiers and anchor_path.is_file():
        try:
            import fast_ledger_check as FLC
            anchor=json.loads(anchor_path.read_bytes())
            res=FLC.fast_ledger_check(root,anchor,head_rev='WORKTREE')
            if res.get('mode')=='git_merkle_unchanged':
                return {'status':'current','mode':res['mode'],'source':res['source'],'path':str(root/'recovery/accepted.json')}
        except Exception:
            pass  # Fall through to full check whenever anchor doesn't apply or anything changed!
    from project_manifest import ensure
    ensure(root/'decomp/recovered')
    from source_coverage import measure,union
    path=root/'recovery/accepted.json'
    old=json.loads(path.read_bytes())if path.exists()else{}
    experiments=sorted(set(old.get('experiments',[]))|set(experiments))
    scripts=dict(old.get('experiment_verifiers',{}))
    for value in verifiers:
        report,script=value.split('=',1);scripts[report]=script
    experiment_scripts(root,{'experiments':experiments,'experiment_verifiers':scripts})
    result=measure([root/p for p in experiments]);functions={}
    for row in result['ledger']:
        item=functions.setdefault(row['va'],{'va':row['va'],'ranges':[],'indexed_ranges':[],'proof_sources':[]})
        source=row['source'];candidate=Path(source)
        if candidate.is_absolute():
            try:source=candidate.relative_to(root).as_posix()
            except ValueError:pass  # Frozen historical labels remain evidence, not executable paths.
        item['ranges']+=row['proved_ranges'];item['indexed_ranges']+=row['indexed_ranges'];item['proof_sources'].append(source)
    # source absorption v1 (wave 13, tools/recovery_source_absorption.py): an accepted fragment row that a later fresh proof of
    # its whole routine contains is retired into that routine's entry (union of ranges: no double credit)
    import recovery_source_absorption
    folded=recovery_source_absorption.fold(functions,json.loads((root/'decomp/recovered/project.json').read_bytes()))
    for item in functions.values():
        item['ranges']=union(item['ranges']);item['indexed_ranges']=union(item['indexed_ranges']);item['proof_sources']=sorted(set(item['proof_sources']))
    if folded:  # the folded VAs are no longer bodies of their own
        result['source']=dict(result['source'],unique_bodies=len(functions),unique_indexed_bodies=sum(1 for f in functions.values()if f['indexed_ranges']))
    value={'schema':1,'binary_sha256':'1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040',
           'index_sha256':result['index_sha256'],'denominator':result['denominator'],'source':result['source'],
           'experiments':experiments,'functions':[functions[k]for k in sorted(functions)],
           'claim':'Source-only complete proofs; native VA/owned intervals deduplicated. Frozen index remains incomplete/versioned. DCU, ASM, identities and placeholders excluded.'}
    if scripts:value['experiment_verifiers']=scripts
    if check:
        if value!=old:raise Refusal('ledger_stale','Run ledger, review its source-only union, and commit it before validation')
    else:path.parent.mkdir(exist_ok=True);path.write_bytes(encoded(value))
    return {'status':'current'if check else'written','source':value['source'],'path':str(path)}

def experiment_scripts(root,ledger):
    """Each separately accepted experiment declares a committed fresh verifier."""
    scripts=ledger.get('experiment_verifiers',{});result=[]
    for report in ledger.get('experiments',[]):
        report_path=(Path(root)/report).resolve()
        try:report_path.relative_to(Path(root).resolve())
        except ValueError:raise Refusal('experiment_report_outside','Report must be committed inside this repository')
        if Path(report).is_absolute()or not report_path.is_file():raise Refusal('experiment_report_missing',report)
        name=scripts.get(report)
        if not name:raise Refusal('experiment_verifier_missing','Declare a fresh verifier for '+report+' with ledger --experiment-verifier REPORT=SCRIPT')
        if Path(name).is_absolute():raise Refusal('experiment_verifier_outside','Use a portable repository-relative verifier path')
        path=(Path(root)/name).resolve()
        try:relative=path.relative_to(Path(root).resolve())
        except ValueError:raise Refusal('experiment_verifier_outside','Verifier must be committed inside this repository')
        if not path.is_file()or path.suffix!='.py':raise Refusal('experiment_verifier_missing',str(relative))
        result.append(str(relative))
    return sorted(set(result))

def main(argv=None):
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--repo',type=Path,default=Path(__file__).resolve().parents[1]);ap.add_argument('--remote',default=os.environ.get('C3_RECOVERY_REMOTE','origin'));ap.add_argument('--main',default=os.environ.get('C3_RECOVERY_MAIN','main'))
    commands=ap.add_subparsers(dest='action',required=True)
    commands.add_parser('doctor');commands.add_parser('sync')
    status_p=commands.add_parser('status');status_p.add_argument('--compact',action='store_true',help='compact summary of active claims instead of dumping 27 MB claims.json')
    archive=commands.add_parser('archive-evidence',help='Query the verified VCL and GLScene archive')
    archive.add_argument('options',nargs=argparse.REMAINDER)
    vcl=commands.add_parser('vcl-receipt',help='Trace Delphi inputs and repeat the six installed Forms/Graphics proofs')
    vcl.add_argument('options',nargs=argparse.REMAINDER)
    decl=commands.add_parser('emit-declaration',help='Emit an ordered Pascal declaration for an archive carrier')
    decl.add_argument('spec',type=Path)
    decl.add_argument('name')
    first=commands.add_parser('prepare-bindings',help='Preview verified VCL bindings and their byte yield before strict trials')
    from recovery_scan import arguments as scan_arguments
    scan_arguments(commands.add_parser('scan', help='Stream local Delphi MAP discovery and strict binding trials'))
    from recovery_accept_batches import arguments as accept_arguments
    accept_arguments(commands.add_parser('accept-batches', help='Freshly install and verify a group with one ledger and preflight'))
    first.add_argument('--forecast',type=Path,required=True)
    first.add_argument('--carrier',type=Path,required=True)
    first.add_argument('--family-evidence',action='store_true',help='Verify additional linked-family VCL witnesses')
    first.add_argument('--accepted-witnesses', metavar='REV',
                       help='Replay missing bindings from accepted proofs in this local Git revision')
    first.add_argument('--receipt',required=True)
    first.add_argument('--claim',help='Owned claim for strict trials on unpublished bodies')
    first.add_argument('--rank',type=int,action='append',metavar='N',
                       help='Select a forecast family. Repeat --rank for multiple families on one verified carrier')
    first.add_argument('--verify',action='store_true')
    first.add_argument('--last-dependency',action='store_true',
                       help='Verify ready bodies, then retry consumers as their final checked binding arrives')
    review=commands.add_parser('review-refusals',help='Review archived VCL and Actions refusals and replay supported proofs')
    review.add_argument('--symbol',action='append')
    review.add_argument('--list',type=Path,help='Text file with one qualified symbol per line')
    review.add_argument('--snapshot',choices=('current','click','setdown','forms','graphics'),default='current')
    review.add_argument('--run-id',default='e1198ed549fb42b58bd01f2d676df905')
    review.add_argument('--receipt',default='d3296685ed3ac855713ff3f33babce71c64a13bd26fe4986c6435274489ad6b1')
    review.add_argument('--replay',action='store_true',help='Run the compatible strict verifiers on the saved carrier')
    review.add_argument('--resume',help='SHA256 of a prior strict replay state')
    review.add_argument('--from-scenario',help='Reuse successful siblings from this authenticated producer scenario')
    review.add_argument('--archive-index',action='store_true',help='List supported archives, per-run artifacts and evidence gaps')
    review.add_argument('--previous-review',help='Digest of a saved review to resume across families')
    review.add_argument('--dispatch-archives',type=Path,help='Root of the inventoried ActionDispatch carrier copies')
    review.add_argument('--family-archives',type=Path,help='Root of the inventoried ActionFamily carrier copies')
    review.add_argument('--dpr',type=Path,help='Forecast missing MAP names in this proposed ActionFamily DPR')
    catalog=commands.add_parser('catalog',help='Search the read-only native discovery catalog')
    catalog.add_argument('--name');catalog.add_argument('--va');catalog.add_argument('--status');catalog.add_argument('--limit',type=int);catalog.add_argument('--all',action='store_true');catalog.add_argument('--regions',action='store_true')
    catalog.add_argument('--evidence',action='store_true');catalog.add_argument('--attempt-report',action='append',default=[]);catalog.add_argument('--journal',action='append',default=[])
    catalog.add_argument('--attempt-archive',action='append',default=[]);catalog.add_argument('--format',choices=('summary','json'));catalog.add_argument('--save-evidence')
    diagnose=commands.add_parser('diagnose',help='Explain saved proof artifacts without compiling')
    diagnostic_input=diagnose.add_mutually_exclusive_group(required=True)
    diagnostic_input.add_argument('--report');diagnostic_input.add_argument('--attempt')
    diagnose.add_argument('--va',required=True);diagnose.add_argument('--bundle');diagnose.add_argument('--format',choices=('text','json'),default='text')
    for action in ('measure','investigate'):
        observe=commands.add_parser(action,help='Optional batch or investigation measurement')
        observe.add_argument('--journal');observe.add_argument('options',nargs=argparse.REMAINDER)
    setup=commands.add_parser('setup');setup.add_argument('--ghidra-install');setup.add_argument('--ghidra-project');setup.add_argument('--uv');setup.add_argument('--reference-exe');setup.add_argument('--install-rpc',action='store_true');setup.add_argument('--skip-venv',action='store_true')
    commands.add_parser('ghidra-init')
    claim=commands.add_parser('claim');claim.add_argument('--actor',required=True);claim.add_argument('--task',required=True);claim.add_argument('--va',action='append',default=[]);claim.add_argument('--range',action='append',default=[]);claim.add_argument('--ownership');claim.add_argument('--resource',action='append',default=[]);claim.add_argument('--upstream-input',action='append',default=[],help='Tracked source/checker dependency; enables unrelated-main run after a complete declaration')
    for action in ['renew','finish','release','recover','publish','rebind']:
        parser=commands.add_parser(action);parser.add_argument('--claim',required=True)
        if action in ['finish','release']:parser.add_argument('--reason',required=True)
        if action=='finish':parser.add_argument('--data-inventory',type=Path,help='Guarded source inventory of remote main: finish a data-batch claim by its published physical owners')
    dataInventory=commands.add_parser('data-inventory',help='Guarded source inventory of this clean checkout of remote main, finish evidence for data claims');dataInventory.add_argument('--output',required=True,type=Path)
    run=commands.add_parser('run');run.add_argument('--claim',required=True);run.add_argument('--capture-spec')
    run.add_argument('--batch',type=Path,help='Actual native cases or a manifest of VA/ranges to reserve before starting')
    run.add_argument('--maintenance',action='store_true',help='Resource-only work that does not recover native bodies')
    run.add_argument('--review-report');run.add_argument('--review-symbol');run.add_argument('--changed-fact')
    run.add_argument('command',nargs=argparse.REMAINDER)
    reserve=commands.add_parser('reserve',help='Extend an active claim before dispatching newly discovered native targets')
    reserve.add_argument('--claim',required=True);reserve.add_argument('--batch',required=True,type=Path)
    validate=commands.add_parser('validate');validate.add_argument('--claim',required=True);validate.add_argument('--proof-script',action='append',default=[]);validate.add_argument('--full',action='store_true',help='force full historical validation instead of O(Delta) sparse checkpoint')
    early=commands.add_parser('preflight');early.add_argument('--base',default='origin/main')
    reg=commands.add_parser('ledger');reg.add_argument('--experiment',action='append',default=[]);reg.add_argument('--experiment-verifier',action='append',default=[],metavar='REPORT=SCRIPT');reg.add_argument('--check',action='store_true');reg.add_argument('--full',action='store_true',help='force full 437 MB manifest materialization and full history measure')
    assets=commands.add_parser('runtime-assets');assets.add_argument('--installed',type=Path,required=True);assets.add_argument('--destination',type=Path,required=True)
    args=ap.parse_args(argv);root=args.repo.resolve()
    if args.action=='catalog':
        from native_catalog_overlay import catalog_main
        options=[]
        for key in ('name','va','status','limit','format','save_evidence'):
            value=getattr(args,key)
            if value is not None:options.extend(['--'+key.replace('_','-'),str(value)])
        if args.all:options.append('--all')
        if args.regions:options.append('--regions')
        if args.evidence:options.append('--evidence')
        for key in ('attempt_report','journal','attempt_archive'):
            for value in getattr(args,key):options.extend(['--'+key.replace('_','-'),value])
        return catalog_main(options,root,args.remote,args.main)
    if args.action=='archive-evidence':
        if root!=Path(__file__).resolve().parents[1]:raise ValueError('Use the entry point of the selected checkout')
        from recovery_archive_evidence import main as archive_evidence
        return archive_evidence(args.options)
    if args.action=='vcl-receipt':
        if root!=Path(__file__).resolve().parents[1]:raise ValueError('Use the entry point of the selected checkout')
        from recovery_vcl_receipt import main as vcl_receipt
        return vcl_receipt(args.options)
    if args.action=='emit-declaration':
        from recovery_declaration import emit
        print(emit(json.loads(args.spec.read_bytes())[args.name]))
        return 0
    if args.action=='prepare-bindings':
        if root!=Path(__file__).resolve().parents[1]:raise ValueError('Use the entry point of the selected checkout')
        from recovery_prebind import bodies_of,run as prepare_bindings
        if args.verify or args.last_dependency:
            import tempfile
            from recovery_batch_targets import admit_unpublished
            raw=args.forecast.read_bytes()
            families=json.loads(raw)['families']
            selected=[f for f in families if not args.rank or f['rank'] in args.rank]
            if args.rank and {f['rank'] for f in selected}!=set(args.rank):
                raise ValueError('Unknown family rank')
            admit_unpublished(Repository(root,args.remote,args.main),
                              args.claim or os.environ.get('C3_RECOVERY_CLAIM'),bodies_of(selected))
            # The strict producer must consume the same selection that was admitted.
            with tempfile.TemporaryDirectory() as tmp:
                args.forecast=Path(tmp)/'forecast.json'
                args.forecast.write_bytes(raw)
                return prepare_bindings(args)
        return prepare_bindings(args)
    from recovery_setup import load_config
    core=load_config(root).get('core_python')
    if args.action!='setup'and core and Path(core).resolve()!=Path(sys.executable).resolve():
        if not Path(core).exists():raise Refusal('python_environment_missing','Configured core venv disappeared; rerun setup')
        return subprocess.run([core,str(Path(__file__).resolve()),*(sys.argv[1:]if argv is None else argv)]).returncode
    if args.action in ('scan','accept-batches'):
        if root!=Path(__file__).resolve().parents[1]:raise ValueError('Use the entry point of the selected checkout')
        if args.action=='scan':
            from recovery_scan import scan
            return scan(args, Repository(root,args.remote,args.main))
        from recovery_accept_batches import run as accept_batches
        return accept_batches(args, Repository(root,args.remote,args.main))
    if args.action=='review-refusals':
        if root!=Path(__file__).resolve().parents[1]:raise ValueError('Use the entry point of the selected checkout')
        sys.path.insert(0,str(root/'decomp/experiments/precompile-ranking-20261118'))
        from refusal_review import main as review_refusals
        return review_refusals(args)
    if args.action=='diagnose':
        import proof_diagnostics
        options=['--attempt' if args.attempt else '--report',args.attempt or args.report,'--va',args.va,'--format',args.format]
        if args.bundle:options.extend(['--bundle',args.bundle])
        return proof_diagnostics.main(options,root=root)
    if args.action in ('measure','investigate'):
        options=(['--journal',args.journal] if args.journal else [])+args.options
        if args.action=='investigate':
            from recovery_investigation import main as observe
            return observe(options,root=root)
        if root!=Path(__file__).resolve().parents[1]:raise ValueError('Batch measurement must use its own checkout')
        import importlib.util
        path=root/'decomp/experiments/recovery-iteration-126/measure.py'
        spec=importlib.util.spec_from_file_location('recovery_batch_measure',path)
        module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
        return module.main(options)
    if args.action in ['setup','doctor','ghidra-init']:
        from recovery_setup import setup as install,doctor,initialize_ghidra
        if args.action=='doctor':result=doctor(root)
        elif args.action=='ghidra-init':result=initialize_ghidra(root)
        else:result=install(root,args.ghidra_install,args.uv,args.reference_exe,args.install_rpc,args.skip_venv,args.ghidra_project)
    elif args.action=='ledger':result=ledger(root,args.experiment,args.check,args.experiment_verifier,full=getattr(args,'full',False))
    elif args.action=='preflight':
        from recovery_preflight import preflight
        result=preflight(Repository(root,args.remote,args.main),args.base)
    elif args.action=='runtime-assets':
        sys.path.insert(0,str(root/'decomp/toolchain/c3'));from runtime_environment import snapshot
        args.destination.resolve().relative_to(root)
        result=snapshot(args.installed,args.destination)
        result={'status':'copied','manifest':str(args.destination/'owned-assets.json'),'folders':list(result['folders'])}
    else:
        repo=Repository(root,args.remote,args.main)
        if args.action=='status' and getattr(args,'compact',False):
            sys.path.insert(0,str(root/'decomp/toolchain/c3'))
            import fast_recovery_ops as FRO
            result=FRO.cmd_status(args.remote,fetch=False)
        elif args.action in ['sync','status']:result=repo.sync()
        elif args.action=='claim':
            if args.range and not args.ownership:raise Refusal('ownership_missing','Explicit unindexed ranges need independent ownership evidence/note')
            result=repo.claim(args.actor,args.task,repo.targets(args.va,args.range),args.resource,args.ownership,args.upstream_input)
        elif args.action=='renew':result=repo.change(args.claim)
        elif args.action=='reserve':
            from recovery_batch_targets import producer_targets
            result=repo.admit([args.claim],producer_targets(repo,[],args.batch))
        elif args.action=='release':result=repo.change(args.claim,'released',args.reason)
        elif args.action=='finish':result=repo.change(args.claim,'completed',args.reason,data_inventory=args.data_inventory)
        elif args.action=='data-inventory':
            from recovery_data_finish import DataRefusal,produce
            try:result=produce(repo,args.output)
            except DataRefusal as refusal:raise Refusal(refusal.code,str(refusal))
        elif args.action=='recover':result=repo.recover(args.claim)
        elif args.action=='publish':result=repo.publish(args.claim)
        elif args.action=='rebind':result=repo.rebind(args.claim)
        elif args.action=='run':
            from project_manifest import ensure
            ensure(root/'decomp/recovered')
            command=args.command[1:]if args.command[:1]==['--']else args.command
            if command and command[0].lower()in ('python','python.exe'):command[0]=sys.executable
            trial=(args.review_report,args.review_symbol,args.changed_fact)
            if any(trial):
                if not all(trial) or not command:raise ValueError('Supply --review-report, --review-symbol, --changed-fact and a command')
                command=[sys.executable,str(root/'tools/recovery_trial.py'),'--repo',str(root),'--report',args.review_report,
                         '--symbol',args.review_symbol,'--change',args.changed_fact,
                         *(['--spec',args.capture_spec] if args.capture_spec else []),'--',*command]
            elif args.capture_spec:
                if not command:raise ValueError('Capture requires a producer command')
                command=[sys.executable,str(root/'tools/recovery_trial.py'),'--repo',str(root),'--spec',args.capture_spec,'--',*command]
            result=repo.run(args.claim,command,manifest=args.batch,maintenance=args.maintenance)
            if result['exit_code']:print(json.dumps(result));return result['exit_code']
        elif args.action=='validate':
            if not getattr(args,'full',False) and not args.proof_script and (root/'recovery/anchor.json').is_file() and (root/'tools/publish_checkpoint.py').is_file():
                return subprocess.run([sys.executable,str(root/'tools/publish_checkpoint.py'),
                                       'validate','--claim',args.claim],cwd=root).returncode
            if (root/'decomp/recovered/project-manifest.json').exists():
                if args.proof_script:
                    raise Refusal('manifest_proof_assignment',
                                  'Declare new proof scripts in ledger first; manifest121 verifies their pinned inputs')
                cache=load_config(root).get('validation_cache',str(root/'.local/cache54'))
                return subprocess.run([sys.executable,str(root/'tools/recovery_fast_validate.py'),
                                       '--claim',args.claim,'--cache',cache],cwd=root).returncode
            # Exact build/ledger are mandatory; optional task scripts supplement them.
            validation=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],[sys.executable,'decomp/decomp.py','mixed','build','--project','recovered'],[sys.executable,'tools/recovery.py','ledger','--check']]
            required=experiment_scripts(root,json.loads((root/'recovery/accepted.json').read_bytes()))
            for name in sorted(set(args.proof_script+required)):
                path=(root/name).resolve();path.relative_to(root)
                if not path.is_file():raise Refusal('proof_script_missing',name)
                validation.append([sys.executable,str(path.relative_to(root))])
            result=repo.validate(args.claim,validation)
    print(json.dumps(result,ensure_ascii=False,indent=2));return 0

if __name__=='__main__':
    try:raise SystemExit(main())
    except (Refusal,ValueError,FileNotFoundError,subprocess.CalledProcessError)as error:
        print(json.dumps({'status':'refused','code':getattr(error,'code','setup_error'),'message':str(error)},ensure_ascii=False),file=sys.stderr)
        raise SystemExit(3 if getattr(error,'code',None)=='accepted_skip'else 2)
