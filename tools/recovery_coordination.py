"""Atomic cross-clone claims and guarded publication through ordinary Git refs."""
import datetime,hashlib,json,os,secrets,shutil,subprocess,sys,time,uuid
from pathlib import Path

COORD='recovery-coordination'
LEDGER='recovery/accepted.json'
PUBLISH_WINDOW='main-publication-window'
READ_TRANSPORT_DELAYS=(.5,1.,2.)
SHARED_INPUTS=('decomp/reference/native_ranges.json','decomp/toolchain/c3',
               'decomp/experiments/validation-policy-80',
               'decomp/experiments/validation-baseline-95',
               'decomp/experiments/validation-fast-119',
               'tools/recovery.py','tools/recovery_coordination.py','tools/recovery_batch_targets.py',
               'tools/project_manifest.py','decomp/experiments/validation-manifest-121',
               'decomp/experiments/validation-process-123')

def transient_read_failure(args,stderr):
    # These commands read the server. Never replay push or a local mutation:
    # a failed push may already have landed and requires the existing recovery.
    if not args or args[0]not in ('fetch','ls-remote'):return False
    message=stderr.lower()
    return (('tls connect error'in message and 'unexpected eof while reading'in message)
            or ('gnutls_handshake() failed'in message and
                ('non-properly terminated'in message or 'error in the pull function'in message))
            or ('schannel:'in message and 'failed to receive handshake'in message)
            or ('unable to access'in message and
                ('connection timed out'in message or 'operation timed out'in message)))

class Refusal(RuntimeError):
    def __init__(self,code,message):self.code=code;super().__init__(message)

def now():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def digest(data):return hashlib.sha256(data).hexdigest()
def encoded(data):return (json.dumps(data,sort_keys=True,indent=2)+'\n').encode()

class Repository:
    def __init__(self,path='.',remote='origin',main='main'):
        self.root=Path(self._execute(Path(path),'rev-parse','--show-toplevel').stdout.strip()).resolve()
        self.remote,self.main=remote,main
        self.local=self.root/'.local/recovery';self.local.mkdir(parents=True,exist_ok=True)
    @staticmethod
    def _execute(root,*args,input=None,check=True):
        # Binary stdin keeps mktree path terminators exact on Windows (no CRLF translation).
        command=['git','-c','http.version=HTTP/1.1',*args]
        payload=input.encode('utf-8')if isinstance(input,str)else input
        for attempt in range(len(READ_TRANSPORT_DELAYS)+1):
            result=subprocess.run(command,cwd=root,input=payload,capture_output=True)
            result.stdout=result.stdout.decode('utf-8',errors='replace');result.stderr=result.stderr.decode('utf-8',errors='replace')
            if not result.returncode or attempt==len(READ_TRANSPORT_DELAYS)or not transient_read_failure(args,result.stderr):break
            time.sleep(READ_TRANSPORT_DELAYS[attempt])
        if check and result.returncode:raise Refusal('git_error',result.stderr.strip()or result.stdout.strip())
        return result
    def git(self,*args,**kwargs):return self._execute(self.root,*args,**kwargs)
    def rev(self,name='HEAD'):return self.git('rev-parse',name).stdout.strip()
    def dirty(self):return bool(self.git('status','--porcelain').stdout)
    def fetch(self):
        main_ref = f'refs/remotes/{self.remote}/{self.main}'
        coord_ref = f'refs/remotes/{self.remote}/{COORD}'
        main_spec = f'refs/heads/{self.main}:{main_ref}'
        coord_spec = f'refs/heads/{COORD}:{coord_ref}'
        result = self.git('fetch', '--atomic', '--no-tags', self.remote,
                          main_spec, coord_spec, check=False)
        if result.returncode == 0:
            return self.rev(main_ref), self.rev(coord_ref)
        # A new remote may have only main. Confirm absence on the server before
        # proceeding; a cached tracking ref cannot establish current ownership.
        exists = self.git('ls-remote', '--exit-code', '--heads', self.remote,
                          'refs/heads/' + COORD, check=False)
        if exists.returncode == 2:
            self.git('fetch', '--no-tags', self.remote, main_spec)
            return self.rev(main_ref), None
        if exists.returncode:
            raise Refusal('remote_unavailable', exists.stderr.strip())
        raise Refusal('git_error', result.stderr.strip())
    def json_at(self,ref,path):
        if path=='decomp/recovered/project.json':
            from project_manifest import load_git
            return load_git(self.root,ref)
        return json.loads(self.git('show',ref+':'+path).stdout)
    def accepted(self,base):
        upstream=self.json_at(base,LEDGER);local=json.loads((self.root/LEDGER).read_text(encoding='utf-8'))
        for key in ['binary_sha256','index_sha256']:
            if local[key]!=upstream[key]:raise Refusal('input_version_changed','Sync the versioned native inputs/ledger before work')
        index=self.root/'decomp/reference/native_ranges.json'
        if index.exists()and digest(index.read_bytes())!=local['index_sha256']:raise Refusal('index_changed','Local index differs from the accepted ledger version')
        return upstream
    def tree_object(self,ref,path):
        result=self.git('rev-parse',f'{ref}:{path}',check=False)
        return result.stdout.strip() if result.returncode==0 else None
    def dependency_changes(self,row,base):
        """A declared, pinned upstream dependency set permits unrelated main growth.

        Legacy claims remain ancestry-gated.  Missing paths are compared too, so
        a newly introduced dependency cannot silently pass as unchanged.
        """
        declared=row.get('upstream_inputs')
        if not declared:return None
        old=row['base_sha']
        if self.git('merge-base','--is-ancestor',old,base,check=False).returncode:
            raise Refusal('base_diverged','Remote main no longer descends from the claimed base')
        paths=sorted(set(SHARED_INPUTS)|set(declared))
        return [path for path in paths if self.tree_object(old,path)!=self.tree_object(base,path)]
    def state(self,parent):
        return self.json_at(parent,'claims.json')if parent else {'schema':1,'claims':[],'claim':'Atomic Git ref updates; no automatic expiration or takeover.'}
    def token_path(self,identity):return self.local/(identity+'.owner.json')
    def token(self,identity):
        try:return json.loads(self.token_path(identity).read_text())['token']
        except FileNotFoundError:raise Refusal('not_owner','This checkout has no ownership capability for this claim')
    def owner(self,row,identity):
        if row['owner_token_sha256']!=digest(self.token(identity).encode()):raise Refusal('not_owner','Ownership capability was revoked or belongs to another claim')
    def mutate(self,operation,label,*,unchanged=None):
        transaction=str(uuid.uuid4())
        for attempt in range(12):
            base,parent=self.fetch();accepted=self.accepted(base);state=self.state(parent)
            confirmed=next((t for t in state.get('transactions',[])if t['id']==transaction),None)
            if confirmed is not None:return confirmed['result']
            result=operation(state,base,accepted)
            if unchanged and unchanged(result):
                return result
            state['transactions']=(state.get('transactions',[])+[{'id':transaction,'at':now(),'result':result}])[-128:]
            blob=self.git('hash-object','-w','--stdin',input=encoded(state).decode()).stdout.strip()
            tree=self.git('mktree',input=f'100644 blob {blob}\tclaims.json\n').stdout.strip()
            args=['commit-tree',tree]
            if parent:args+=['-p',parent]
            commit=self.git(*args,input=label+'\n').stdout.strip()
            pushed=self.git('push',self.remote,f'{commit}:refs/heads/{COORD}',check=False)
            if pushed.returncode==0:return result
            # Never force; fetch and reevaluate every conflict against the winning state.
            remote=self.git('ls-remote','--heads',self.remote,'refs/heads/'+COORD,check=False)
            current=remote.stdout.split()[0]if remote.returncode==0 and remote.stdout.strip()else None
            if current==parent:raise Refusal('push_failed',pushed.stderr.strip())
            time.sleep(min(.05*(attempt+1),.4))
        raise Refusal('coordination_busy','Concurrent updates did not settle; no claim was granted')
    def sync(self):
        base,parent=self.fetch();accepted=self.accepted(base)
        return {'remote_main':base,'local_head':self.rev(),'dirty_worktree_preserved':self.dirty(),
                'base_is_ancestor':self.git('merge-base','--is-ancestor',base,'HEAD',check=False).returncode==0,
                'accepted_bodies':len(accepted['functions']),'claims':self.state(parent)['claims']}
    def targets(self,entries=(),ranges=()):
        index=json.loads((self.root/'decomp/reference/native_ranges.json').read_text(encoding='utf-8'))
        result=[]
        for entry in entries:
            va=int(entry,16);row=index['ranges'].get(str(va))
            if not row:raise Refusal('unindexed_entry','Use an explicit --range and --ownership note for independently owned, unindexed code')
            result.append({'va':va,'ranges':[[c['start'],c['end']]for c in row['chunks']]})
        for value in ranges:
            lo,hi=(int(x,16)for x in value.split(':'))
            if not 0<=lo<hi<=0x100000000:raise Refusal('invalid_range','Require a valid 32-bit native address interval')
            result.append({'va':lo,'ranges':[[lo,hi]]})
        return result
    @staticmethod
    def overlap(left,right):return any(a<d and c<b for a,b in left for c,d in right)
    @classmethod
    def reused(cls,targets,accepted):
        for target in targets:
            for row in accepted['functions']:
                if target['va']==row['va']or cls.overlap(target['ranges'],row['ranges']):return row['va']
        return None
    def claim(self,actor,task,targets,resources=(),ownership=None,upstream_inputs=()):
        if not actor.strip()or not task.strip()or any(not r.strip()for r in resources):raise Refusal('invalid_identity','Actor, task and resource names must be nonempty')
        if not targets and not resources:raise Refusal('empty_claim','Declare native targets or a named maintenance resource')
        if PUBLISH_WINDOW in resources and targets:
            raise Refusal('invalid_publication_window','The integrator owns a resource-only publication window; source agents keep separate VA claims')
        identity=str(uuid.uuid4());token=secrets.token_hex(32)
        inputs=[]
        for path in upstream_inputs:
            item=Path(path)
            if item.is_absolute() or '..' in item.parts or not path.strip():
                raise Refusal('invalid_dependency','Use repository-relative upstream input paths')
            inputs.append(item.as_posix().rstrip('/'))
        row={'id':identity,'actor':actor,'task':task,'targets':targets,'resources':sorted(set(resources)),
             'status':'active','created_at':now(),'renewed_at':now(),'owner_token_sha256':digest(token.encode()),'ownership_note':ownership}
        def apply(state,base,accepted):
            reused=self.reused(targets,accepted)
            if reused is not None:raise Refusal('accepted_skip',f'Already accepted or overlapping source: {reused:08X}; reuse it')
            for other in state['claims']:
                if other['status']not in ('active','publishing')or other['binary_sha256']!=accepted['binary_sha256']:continue
                overlap=self.overlap([r for t in targets for r in t['ranges']],[r for t in other['targets']for r in t['ranges']])
                if overlap or set(resources)&set(other['resources']):raise Refusal('claim_conflict','Target is owned by '+other['id']+' ('+other['task']+')')
            row.update(binary_sha256=accepted['binary_sha256'],index_sha256=accepted['index_sha256'],base_sha=base)
            if inputs:
                missing=[path for path in inputs if not self.tree_object(base,path)]
                if missing:raise Refusal('dependency_missing','Upstream input absent at claim base: '+', '.join(missing))
                row['upstream_inputs']=sorted(set(inputs))
            state['claims'].append(row);return row
        self.token_path(identity).write_bytes(encoded({'id':identity,'token':token}))
        try:return self.mutate(apply,'Claim '+task)
        except Exception:
            # Local capability alone is never a granted claim; preserve it for uncertain network outcomes.
            raise
    def current(self,identity,allow_publishing=False,check_reuse=True):
        base,parent=self.fetch();accepted=self.accepted(base);state=self.state(parent)
        row=next((r for r in state['claims']if r['id']==identity),None)
        if row is None:raise Refusal('unknown_claim','Claim is not present on the canonical remote')
        self.owner(row,identity)
        if row['status']not in (('active','publishing')if allow_publishing else ('active',)):raise Refusal('inactive_claim','Claim is '+row['status'])
        if check_reuse and self.reused(row['targets'],accepted)is not None:raise Refusal('accepted_skip','Upstream already accepted this work; reuse it instead of repeating analysis')
        return row,base,accepted
    @staticmethod
    def require_publication_window(row):
        if PUBLISH_WINDOW not in row['resources'] or row['targets']:
            raise Refusal('publication_window_required',
                          'Only the active integrator claim may run a full checkpoint or publish main; hand off ready commits and retain VA claims')
    def change(self,identity,status=None,reason=None,data_inventory=None,inventory_cache=None):
        if data_inventory is not None and status!='completed':raise Refusal('invalid_request','A data inventory is finish evidence only')
        def apply(state,base,accepted):
            row=next((r for r in state['claims']if r['id']==identity),None)
            if row is None:raise Refusal('unknown_claim',identity)
            self.owner(row,identity)
            if row['status']!='active':raise Refusal('inactive_claim','Use recover for an interrupted publication; inactive claims cannot be renewed/released')
            if status and row.get('scan_batches'):
                raise Refusal('batch_running', 'A reserved scanner batch is still outstanding')
            if status == 'released' and row.get('hold_until_main'):
                raise Refusal('awaiting_publication', 'Batch recovery started; keep ownership until finish verifies the ranges in remote main')
            if status=='completed' and data_inventory is not None:
                # Data batches own physical bytes, not ledger functions: require the published inventory's owner.
                from recovery_data_finish import DataRefusal,verify
                try:evidence=verify(self.root,base,accepted,row,data_inventory,inventory_cache)
                except DataRefusal as refusal:raise Refusal(refusal.code,str(refusal))
                row['data_finish']={'experiment':evidence['experiment'],'bytes':evidence['bytes'],'main':base}
            elif status=='completed':
                from recovery_batch_targets import merge_ranges
                owned=[r for t in row['targets']for r in t['ranges']]
                if not owned:raise Refusal('validation_required','Maintenance work completes through guarded publish, or is explicitly released')
                proved=merge_ranges(r for t in accepted['functions']for r in t['ranges'])
                if owned and not all(any(a<=lo and hi<=b for a,b in proved)for lo,hi in owned):raise Refusal('proof_missing','Finish requires every claimed interval in the upstream accepted ledger')
            row.update(renewed_at=now())
            if status:row.update(status=status,reason=reason,finished_at=now())
            return row
        return self.mutate(apply,'Update claim '+identity)
    def check_run_base(self,row,base):
        if self.git('merge-base','--is-ancestor',base,'HEAD',check=False).returncode:
            changed=self.dependency_changes(row,base)
            if changed is None or changed:
                detail='; changed upstream inputs: '+', '.join(changed) if changed else ''
                raise Refusal('stale_base','Integrate latest remote main before expensive work'+detail)

    def admit(self, identities, targets, *, scan=False):
        """Reserve every producer interval in one Git update before dispatch."""
        from recovery_batch_targets import normalize, overlap_lookup
        batch = normalize(targets)
        identities = list(dict.fromkeys(identities))
        ticket = str(uuid.uuid4()) if scan else None
        if not identities:
            raise Refusal('claim_required', 'Source recovery needs the owning claim')
        if scan and len(identities) != 1:
            raise Refusal('claim_required', 'A scanner dispatch needs one owning claim')

        def apply(state, base, accepted):
            rows = {r['id']: r for r in state['claims']}
            owners = []
            for identity in identities:
                row = rows.get(identity)
                if row is None:
                    raise Refusal('unknown_claim', identity)
                self.owner(row, identity)
                if row['status'] != 'active' or row['binary_sha256'] != accepted['binary_sha256'] or row['index_sha256'] != accepted['index_sha256']:
                    raise Refusal('inactive_claim', 'Require an active claim for this native image and index')
                if PUBLISH_WINDOW in row['resources']:
                    raise Refusal('invalid_publication_window', 'Use a separate native claim for source work')
                if any(resource.startswith('diagnostics:script-errors:v1:') for resource in row['resources']):
                    raise Refusal('native_claim_required', 'The diagnostics task board manages resource-only claims')
                self.check_run_base(row, base)
                owners.append(row)
            accepted_here = overlap_lookup(accepted['functions'])
            foreign = overlap_lookup([t for r in rows.values() if r['id'] not in identities
                                and r['status'] in ('active','publishing')
                                and r['binary_sha256'] == accepted['binary_sha256'] for t in r['targets']])
            owned = [overlap_lookup(r['targets']) for r in owners]
            additions = [[] for r in owners]
            allowed, skipped = [], []
            for target in batch:
                reason = 'accepted_skip' if accepted_here(target) else 'claim_conflict' if foreign(target) else None
                matches = [i for i, intersects in enumerate(owned) if intersects(target)]
                if len(matches) > 1:
                    reason = 'split_ownership'
                if reason:
                    if not scan:
                        raise Refusal(reason, f"Cannot reserve native intervals at {target['va']:08X}")
                    skipped.append(dict(va=target['va'], reason=reason))
                    continue
                index = matches[0] if matches else 0
                additions[index].append(target)
                allowed.append(target['va'])
            changed = False
            for row, extra in zip(owners, additions):
                if extra:
                    combined = normalize(row['targets'] + extra)
                    if not scan and row.get('hold_until_main') and not row.get('scan_batches') and combined == row['targets']:
                        continue
                    changed = True
                    if scan:
                        if not row.get('scan_batches'):
                            row['retained_targets'] = row['targets']
                        row.setdefault('scan_batches', {})[ticket] = extra
                    else:
                        if row.get('scan_batches'):
                            row['retained_targets'] = normalize(row['retained_targets'] + extra)
                        row['hold_until_main'] = True
                    row['targets'] = combined
                    row['renewed_at'] = now()
            for i, extra in enumerate(additions[:-1]):
                siblings = overlap_lookup([t for other in owners[i+1:] for t in other['targets']])
                if any(siblings(target) for target in extra):
                    raise Refusal('split_ownership', 'Two source claims would cover the same batch interval')
            return dict(allowed=allowed, skipped=skipped, base=base, ticket=ticket if allowed else None,changed=changed)
        return self.mutate(apply, 'Reserve recovery batch '+identities[0],unchanged=lambda result: not result['changed'])

    def finish_scan(self, identity, ticket, ready):
        """Release speculative ranges after the worker returns, retaining exact ready bytes."""
        from recovery_batch_targets import normalize
        proved = normalize(ready) if ready else []
        def apply(state, base, accepted):
            row = next(r for r in state['claims'] if r['id']==identity)
            self.owner(row, identity)
            if row['status'] != 'active' or ticket not in row.get('scan_batches', {}):
                raise Refusal('batch_missing', 'No active scanner dispatch with this ticket')
            reserved = {t['va']: t['ranges'] for t in row['scan_batches'].pop(ticket)}
            for t in proved:
                if not all(any(a<=lo and hi<=b for a,b in reserved.get(t['va'],[])) for lo,hi in t['ranges']):
                    raise Refusal('undeclared_result', f"Scanner returned unreserved bytes at {t['va']:08X}")
            if proved:
                row['retained_targets'] = normalize(row['retained_targets'] + proved)
                row['hold_until_main'] = True
            targets = row['retained_targets'] + [t for job in row['scan_batches'].values() for t in job]
            row['targets'] = normalize(targets) if targets else []
            if not row['scan_batches']:
                del row['scan_batches'], row['retained_targets']
            return dict(claim=identity, ready=len(proved))
        return self.mutate(apply, 'Finish scanner dispatch '+ticket)

    def run(self,identity,command,*,manifest=None,maintenance=False):
        if not command:raise Refusal('command_missing','Supply a command after --')
        from recovery_batch_targets import producer_targets
        targets = producer_targets(self, command, manifest)
        if targets is None:
            args = list(command[1:])
            while args and args[0] in ('-B','-u'):
                args.pop(0)
            script = (self.root / args[0]).resolve() if args and str(args[0]).endswith('.py') else None
            dynamic = (script == self.root/'tools/recovery_planned_scan.py' or
                       (script == self.root/'tools/recovery.py' and args[1:2] in (['scan'],['accept-batches'])))
            row,base,_=self.current(identity,check_reuse=not dynamic)
            self.check_run_base(row,base)
            if not dynamic and (not maintenance or row['targets']):
                raise Refusal('batch_required', 'Native recovery requires producer cases or --batch; resource-only maintenance must be explicit')
        else:
            self.admit([identity],targets)
        env = dict(os.environ, C3_RECOVERY_CLAIM=identity, C3_RECOVERY_REMOTE=self.remote, C3_RECOVERY_MAIN=self.main)
        result=subprocess.run(command,cwd=self.root,env=env)
        return {'claim':identity,'exit_code':result.returncode}
    def rebind(self,identity):
        """Rebind a fast119 receipt only across documentation-only integration."""
        _,base,accepted=self.current(identity)
        if self.dirty():raise Refusal('dirty_worktree','Commit integrated documentation before rebinding')
        path=self.local/(identity+'.validation.json')
        try:receipt=json.loads(path.read_bytes())
        except FileNotFoundError:raise Refusal('validation_missing','No prior validation receipt')
        commands=receipt.get('commands',[])
        fast119=any(any(route in str(argument).replace('\\','/') for route in
                            ('validation-fast-119/runner.py','validation-fast-120/runner.py'))
                    for command in commands for argument in command.get('command',[]))
        if (receipt.get('claim')!=identity or not commands or not fast119
            or any(command.get('exit_code')!=0 for command in commands)):
            raise Refusal('receipt_invalid','Original validation receipt does not match this successful claim')
        old_head,old_base=receipt['head'],receipt['remote_base']
        evidence_head=receipt.get('rebound_from',{}).get('head',old_head)
        evidence_base=receipt.get('rebound_from',{}).get('remote_base',old_base)
        head=self.rev()
        if self.git('merge-base','--is-ancestor',base,head,check=False).returncode:
            raise Refusal('stale_base','Integrate current remote main before rebinding')
        if self.git('merge-base','--is-ancestor',old_head,head,check=False).returncode:
            raise Refusal('validation_diverged','Integrated HEAD must descend from validated HEAD')
        if self.git('merge-base','--is-ancestor',old_base,base,check=False).returncode:
            raise Refusal('base_diverged','Remote main must descend from the validated base')
        from recovery_preflight import documentation_only
        if not documentation_only(self,old_base,base) or not documentation_only(self,old_head,head):
            raise Refusal('executable_inputs_changed','Code, data, ledger, proof or build input changed; run full validation')
        work=Path(receipt['worktree'])
        executions=list((work/'.local/fast119').glob('execution-*.json'))
        valid=[]
        for item in executions:
            evidence=json.loads(item.read_bytes())
            if (evidence.get('route') in ('fast119','fast120') and evidence.get('passed') is True
                and evidence.get('complete') is True and evidence.get('head')==evidence_head
                and evidence.get('remote_base')==evidence_base
                and evidence.get('full_EXE_sha256')==accepted['binary_sha256']
                and evidence.get('current_baseline',{}).get('route')=='canonical-cache95'
                and evidence.get('current_baseline',{}).get('sha256')==accepted['binary_sha256']
                and evidence.get('current_baseline',{}).get('whole_file_byte_exact') is True
                and evidence.get('audit',{}).get('protected_digest')
                and sorted(x.get('script') for x in evidence.get('new_executions',[]))
                    == sorted(evidence['audit'].get('new',[]))):
                valid.append(item)
        if len(valid)!=1:raise Refusal('evidence_missing','Require one intact fast119 execution record from the original validation')
        receipt.setdefault('rebound_from',{'head':evidence_head,'remote_base':evidence_base,
                                          'execution':str(valid[0]),'at':now()})
        receipt.setdefault('rebinds',[]).append({'head':head,'remote_base':base,'at':now()})
        receipt.update(head=head,remote_base=base)
        path.write_bytes(encoded(receipt))
        return receipt
    def validate(self,identity,commands,sparse=None,extra_sparse=(),cleanup_sparse=True):
        row,base,_=self.current(identity)
        self.require_publication_window(row)
        if self.dirty():raise Refusal('dirty_worktree','Commit the proposed source/proofs first; no stash/reset is performed')
        if self.git('merge-base','--is-ancestor',base,'HEAD',check=False).returncode:raise Refusal('stale_base','Integrate latest remote main on your isolated branch, then validate')
        local=json.loads((self.root/LEDGER).read_bytes());proved=[r for f in local['functions']for r in f['ranges']]
        if not all(any(a<=lo and hi<=b for a,b in proved)for target in row['targets']for lo,hi in target['ranges']):
            raise Refusal('ledger_missing','Commit the proved claimed intervals to the accepted ledger before validation')
        head=self.rev();work=self.local/('validation-'+str(uuid.uuid4()))
        # Use fast sparse checkout (~1.5s vs ~150s for 54k files) by default unless legacy full-tree runner or C3_FULL_WORKTREE=1.
        legacy_full_markers=('validation-fast-119','validation-fast-120','checkpoint-route-','recovery-iteration-','run-2026')
        needs_full=os.environ.get('C3_FULL_WORKTREE')=='1' or any(
            any(m in str(arg).replace('\\','/') for m in legacy_full_markers)
            for cmd in commands for arg in cmd
        )
        use_sparse=(not needs_full) if sparse is None else bool(sparse)
        if use_sparse:
            patterns=[
                '/tools/','/decomp/toolchain/','/recovery/','/decomp/recovered/tools/nasm.exe',
                '/decomp/recovered/project-manifest.json','/decomp/recovered/project-manifest/base.json',
                '/decomp/recovered/project-manifest/data-layers/','/decomp/recovered/source-data.json',
                '/decomp/experiments/source-inventory-v13-20261214/','/decomp/experiments/fast-publication-template-20261214/',
                '/decomp/experiments/drm-free-reference-20261127/',
                *extra_sparse,
            ]
            diff_raw=self.git('diff','--name-status','--no-renames',f'{base}..{head}').stdout
            for line in diff_raw.splitlines():
                if '\t' in line:
                    st,rel=line.split('\t',1)
                    if st.strip()!='D':patterns.append('/'+rel.strip().lstrip('/'))
            patterns=list(dict.fromkeys(patterns))
            self.git('worktree','add','--detach','--no-checkout',str(work),head)
            subprocess.run(['git','sparse-checkout','init','--no-cone'],cwd=work,check=True,capture_output=True)
            subprocess.run(['git','sparse-checkout','set','--no-cone','--stdin'],cwd=work,
                           input=('\n'.join(patterns)+'\n').encode('utf-8'),check=True,capture_output=True)
            subprocess.run(['git','checkout',head],cwd=work,check=True,capture_output=True)
            for rel_bin in ('decomp/game/cossacks.exe','decomp/game-g/cossacks.exe'):
                src_bin=self.root/rel_bin;dst_bin=work/rel_bin
                if src_bin.is_file() and not dst_bin.exists():
                    dst_bin.parent.mkdir(parents=True,exist_ok=True)
                    try:os.link(src_bin,dst_bin)
                    except OSError:shutil.copy2(src_bin,dst_bin)
        else:
            self.git('worktree','add','--detach',str(work),head)
        results=[]
        for command in commands:
            result=subprocess.run(command,cwd=work,capture_output=True,text=True,encoding='utf-8',errors='replace')
            (work/('validation-%d.log'%len(results))).write_text(result.stdout+result.stderr,encoding='utf-8')
            results.append({'command':command,'exit_code':result.returncode})
            if result.returncode:raise Refusal('validation_failed',str(work)+' (logs preserved)')
        self.current(identity)
        receipt={'claim':identity,'head':head,'remote_base':base,'validated_at':now(),'sparse':use_sparse,'commands':results,'worktree':str(work)}
        (self.local/(identity+'.validation.json')).write_bytes(encoded(receipt))
        if use_sparse and cleanup_sparse and work.exists():
            subprocess.run(['git','worktree','remove','--force',str(work)],cwd=self.root,capture_output=True)
            shutil.rmtree(work,ignore_errors=True)
        return receipt
    def publish(self,identity):
        row,base,_=self.current(identity)
        self.require_publication_window(row)
        if self.dirty():raise Refusal('dirty_worktree','Commit source/proofs first; local changes remain intact')
        try:receipt=json.loads((self.local/(identity+'.validation.json')).read_bytes())
        except FileNotFoundError:raise Refusal('validation_missing','Validate this exact committed proposal first')
        if receipt['head']!=self.rev()or receipt['remote_base']!=base:raise Refusal('stale_validation','HEAD or remote main changed; integrate, validate and publish again')
        head=self.rev()
        def begin(state,current,accepted):
            target=next(r for r in state['claims']if r['id']==identity);self.owner(target,identity)
            if target['status']!='active':raise Refusal('inactive_claim',target['status'])
            self.require_publication_window(target)
            if current!=base:raise Refusal('stale_base','Remote advanced before publication')
            target.update(status='publishing',publish_head=head,publish_base=base,renewed_at=now());return target
        self.mutate(begin,'Begin publication '+identity)
        pushed=self.git('push',self.remote,f'{head}:refs/heads/{self.main}',check=False)
        result=self.recover(identity)
        if result['status']!='completed':raise Refusal('publish_rejected',pushed.stderr.strip()or'Publication did not reach remote; local work preserved')
        return result
    def recover(self,identity):
        def apply(state,base,accepted):
            row=next((r for r in state['claims']if r['id']==identity),None)
            if row is None:raise Refusal('unknown_claim',identity)
            self.owner(row,identity)
            if row['status']!='publishing':raise Refusal('inactive_claim','Only interrupted/pending publication can be recovered')
            landed=self.git('merge-base','--is-ancestor',row['publish_head'],base,check=False).returncode==0
            row.update(status='completed'if landed else'active',renewed_at=now(),publication_confirmed=landed)
            if landed:row['finished_at']=now()
            return row
        return self.mutate(apply,'Recover publication '+identity)
