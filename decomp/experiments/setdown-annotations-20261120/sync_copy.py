"""Three-way synchronization of the proved SetDown table on an owned project copy."""
from contextlib import contextmanager
from hashlib import sha256
import json
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
FROZEN = '2fec7e65ad212a53aba8036f8cac6ce32dd5ed5bf78de2da5d72d38f8d1d00a1'
GROUP = 'Cossacks Pascal annotations'
KEY = 'ComCtrls.DownMessage.008F39F0'
NAME = 'ComCtrls_DownMessage'
COMMENT = ('ComCtrls.DownMessage[Style = tbsCheck]. False: TB_PRESSBUTTON (1027); '
           'True: TB_CHECKBUTTON (1026). TToolButton.SetDown reads one Integer at 0045A629.')


@contextmanager
def transaction(program,description):
    tx = program.startTransaction(description)
    try:
        yield
    except BaseException:
        program.endTransaction(tx,False)
        raise
    else:
        program.endTransaction(tx,True)


def run(gpr,phase):
    import pyghidra
    from jpype import JArray,JByte
    if not gpr.is_relative_to(ROOT/'recovery-local/setdown-annotations'):
        raise ValueError('Select a private archive project copy')
    pyghidra.start(install_dir=Path(os.environ['GHIDRA_INSTALL_DIR']))
    from ghidra.base.project import GhidraProject
    from ghidra.util.task import TaskMonitor
    from ghidra.program.model.listing import CodeUnit
    from ghidra.program.model.data import ArrayDataType,IntegerDataType,UnsignedIntegerDataType
    from ghidra.program.model.symbol import SourceType
    project = GhidraProject.openProject(str(gpr.parent),gpr.stem,False)
    program = None
    consumer = 'setdown-private-copy'
    try:
        files = project.getProject().getProjectData().getRootFolder().getFiles()
        file, = [f for f in files if str(f.getContentType())=='Program']
        program = file.getDomainObject(consumer,False,False,TaskMonitor.DUMMY)
        frozen = (HERE.parent/'vcl-setdown-20261118/proof.json').read_bytes()
        assert sha256(frozen).hexdigest()==FROZEN
        proof = json.loads(frozen)
        assert str(program.getExecutableSHA256()).lower()==proof['pins']['binary_sha256']
        space = program.getAddressFactory().getDefaultAddressSpace()
        table = space.getAddress(0x8f39f0)
        def memory(address,length):
            buffer = JArray(JByte)(length)
            assert program.getMemory().getBytes(address,buffer)==length
            return bytes(buffer).hex()
        row, = proof['functions']
        assert memory(space.getAddress(row['va']),94)==row['native']
        assert memory(table,8)=='0304000002040000'
        listing,symbols = program.getListing(),program.getSymbolTable()
        def state():
            primary = symbols.getPrimarySymbol(table)
            name = None if primary is None else str(primary.getName(True))
            defined = {}
            for i in range(8):
                at = table.add(i)
                if listing.getInstructionContaining(at) is not None:
                    raise ValueError('Table overlaps an instruction')
                data = listing.getDefinedDataContaining(at)
                if data is not None:
                    start = int(data.getMinAddress().subtract(table))
                    if start<0 or start+data.getLength()>8:
                        raise ValueError('Defined data crosses table boundary')
                    defined[start] = [start,int(data.getLength()),str(data.getDataType().getPathName())]
            comment = listing.getComment(CodeUnit.EOL_COMMENT,table)
            return dict(name=name,type=list(defined.values()),comment=None if comment is None else str(comment))
        initial = state()
        if phase=='inspect':
            return dict(program=str(file.getName()),image_sha256=str(program.getExecutableSHA256()),
                        address='008F39F0',bytes=memory(table,8),initial=initial)
        generated = json.loads((HERE/'table-result.json').read_bytes())
        assert generated['proof_sha256']==FROZEN and generated['native_va']==table.getOffset()
        assert generated['correct']['bytes']==memory(table,8) and generated['correct']['values']==[1027,1026]
        assert generated['native_access']==proof['down_message']['native_access']
        baseline = json.loads((HERE/'baseline.json').read_bytes())
        signed = ArrayDataType(IntegerDataType.dataType,2)
        unsigned = ArrayDataType(UnsignedIntegerDataType.dataType,2)
        desired = dict(name=NAME,type=[[0,8,str(signed.getPathName())]],comment=COMMENT)
        def last():
            if GROUP not in map(str,program.getOptionsNames()):
                return None
            saved = program.getOptions(GROUP).getString(KEY,None)
            return None if saved is None else json.loads(str(saved))
        def plan():
            current = state()
            previous = last() or baseline
            return {k:('unchanged' if current[k]==desired[k] else
                       'apply' if current[k]==previous[k] else 'conflict') for k in desired}
        def set_type(datatype):
            # The preceding range check rejects code and data extending outside the table.
            state()
            comments = [(table.add(i),kind,listing.getComment(kind,table.add(i))) for i in range(8)
                        for kind in (CodeUnit.EOL_COMMENT,CodeUnit.PRE_COMMENT,CodeUnit.POST_COMMENT,
                                     CodeUnit.PLATE_COMMENT,CodeUnit.REPEATABLE_COMMENT)]
            listing.clearCodeUnits(table,table.add(7),False)
            listing.createData(table,datatype)
            for addr,kind,value in comments:
                if listing.getComment(kind,addr)!=value:
                    listing.setComment(addr,kind,value)
        def label(name):
            existing = symbols.getGlobalSymbol(name,table)
            if existing is None:
                existing = symbols.createLabel(table,name,SourceType.USER_DEFINED)
            existing.setPrimary()
        def apply():
            with transaction(program,'Synchronize verified Pascal table'):
                changes = plan()
                if 'conflict' in changes.values():
                    return changes
                if changes['type']=='apply':
                    set_type(signed)
                if changes['name']=='apply':
                    label(NAME)
                if changes['comment']=='apply':
                    listing.setComment(table,CodeUnit.EOL_COMMENT,COMMENT)
                assert state()==desired
                if last()!=desired:
                    program.getOptions(GROUP).setString(KEY,json.dumps(desired,sort_keys=True))
                return changes
        if phase=='preview':
            return dict(before=initial,plan=plan(),last_applied=last())
        if phase=='apply':
            previous = last()
            changes = apply()
            if 'conflict' not in changes.values() and ('apply' in changes.values() or previous!=last()):
                program.save('Synchronize proved SetDown table',TaskMonitor.DUMMY)
            return dict(decisions=changes,after=state(),last_applied=last())
        if phase=='exercise':
            assert initial==baseline and last() is None
            preview = plan()
            assert state()==initial and last() is None
            first = apply()
            assert first==preview and set(first.values())=={'apply'}
            assert set(apply().values())=={'unchanged'}
            program.save('Save verified SetDown annotations',TaskMonitor.DUMMY)
            return dict(preview=preview,applied=first,after=state(),last_applied=last(),repeat=plan())
        if phase=='verify-conflict':
            assert set(apply().values())=={'conflict'}
            assert state()==initial and last()==desired
            return dict(preserved=initial,decisions=plan(),last_applied=last())
        assert phase=='reopen' and initial==desired and last()==desired
        assert set(apply().values())=={'unchanged'}
        conflicts = {}
        for field in ('comment','name','type'):
            with transaction(program,'Independent analyst edit'):
                if field=='comment':
                    listing.setComment(table,CodeUnit.EOL_COMMENT,'Analyst note on toolbar style')
                elif field=='name':
                    label('Reviewer_DownMessage')
                else:
                    set_type(unsigned)
                    # Reapply the existing EOL comment if Ghidra clears it on a type edit.
                    listing.setComment(table,CodeUnit.EOL_COMMENT,COMMENT)
            manual=state()
            verdict=apply()
            assert verdict[field]=='conflict' and all(v=='unchanged' for k,v in verdict.items() if k!=field)
            assert state()==manual and last()==desired
            conflicts[field]=dict(verdict=verdict,preserved=manual[field])
            with transaction(program,'Restore controlled archive edit'):
                if field=='comment':
                    listing.setComment(table,CodeUnit.EOL_COMMENT,COMMENT)
                elif field=='name':
                    label(NAME)
                else:
                    set_type(signed)
                    listing.setComment(table,CodeUnit.EOL_COMMENT,COMMENT)
            assert state()==desired
        repeat=plan()
        with transaction(program,'Persist independent edits on trial copy'):
            set_type(unsigned)
            label('Reviewer_DownMessage')
            listing.setComment(table,CodeUnit.EOL_COMMENT,'Analyst note on toolbar style')
        assert set(apply().values())=={'conflict'}
        program.save('Retain independent analyst changes',TaskMonitor.DUMMY)
        return dict(reopened=initial,repeat=repeat,conflicts=conflicts)
    finally:
        if program is not None:
            program.release(consumer)
        project.close()


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Assertions are required')
    gpr = Path(sys.argv[1]).resolve()
    mode = sys.argv[2]
    result = run(gpr,mode)
    (gpr.parent/(mode+'.json')).write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result),flush=True)
