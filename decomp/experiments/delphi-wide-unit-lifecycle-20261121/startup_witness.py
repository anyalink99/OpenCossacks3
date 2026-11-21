"""Bind Classes startup/teardown storage and typed library initialization calls."""
from pathlib import Path
from address_link import image_bytes, prove_body
from runtime_slots import call,slot,storage

HERE = Path(__file__).resolve().parent
EXP = HERE.parent


def facts(v,helper,c,n,mapped,group,rows,idr,accepted,installed):
    require=helper.require
    images=c,n
    out={}
    by={(r['unit'].casefold(),r['role']):r for r in rows}

    def pair(r):
        return r['ca'],r['va']

    def address(entries,off):
        return tuple(slot(pe,at+off) for pe,at in zip(images,entries))

    def at(entries,off,data):
        require(all(image_bytes(pe,a+off,len(data))==data for pe,a in zip(images,entries)),
                'Different typed lifecycle instruction')

    def named(label,va,native_label=None):
        ca,=mapped[1,label.casefold()]
        require(idr[(native_label or label).casefold()]=={va}, 'Different core lifecycle symbol '+label)
        return ca,va

    def calls(entries,off,target):
        require(tuple(call(pe,a+off) for pe,a in zip(images,entries))==target,'Different lifecycle target')

    def record(pair,basis,**fields):
        out[pair]=dict(kind=basis,**fields)

    def data_cell(symbol,entry,off,receipt):
        pair_=address(entry,off)
        require(mapped[2,symbol.casefold()]=={pair_[0]}, 'Different MAP lifecycle cell '+symbol)
        for pe,a in zip(images,pair_):
            storage(pe,a)
        record(pair_,'paired_typed_lifecycle_storage',symbol=symbol,width=4,**receipt)
        return pair_

    prior=v.load('_lifecycle_prior_complete_fields',
                 EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    if ('classes','initialization') in by or ('classes','finalization') in by:
        cini,nini=named('Classes.Classes',0x42F6AC,'Classes.Initialization')
        cfini,nfini=named('Classes.Finalization',0x42F5FC)
        ini=cini,nini
        fini=cfini,nfini
        source=(v.D/'recovered/pascal-fast-rtl-123/Classes.pas').read_text(encoding='latin1')
        startup=ini,19
        require(address(*startup)==address(fini,19),'Different Classes init/fini counter')
        at(ini,17,b'\x83\x2d')
        at(fini,17,b'\xff\x05')
        counters=address(*startup)
        record(counters,'paired_unit_state_counter',unit='Classes',width=4,operands=[19,19])
        for symbol,cls,ctor,start,release in (
          ('RegGroups','TRegGroups',0x423BE4,85,86),
          ('IntConstList','TThreadList',0x4252F0,102,None),
          ('GlobalFixupList','TThreadList',0x4252F0,119,60)):
            require(symbol+': '+cls+';' in source and symbol+' := '+cls+'.Create;' in source,
                    'Different declaration or constructor for '+symbol)
            at(ini,start-1,b'\xa3')
            calls(ini,start-6,named('Classes.'+cls+'.Create',ctor))
            cell=data_cell('Classes.'+symbol,ini,start,dict(constructor=cls,store=start,teardown=release))
            if release is not None:
                require(address(fini,release)==cell and 'FreeAndNil('+symbol+');' in source,
                        'Different finalizer for '+symbol)
            else:
                free=named('Classes.FreeIntConstList',0x42F3C8)
                calls(fini,45,free)
                require(address(free,7)==cell and 'FreeIntConstList;' in source and 'IntConstList.Free;' in source,
                        'Different integer-constants finalization')
            vmt=v.s.class_identity(c,n,cls)
            require(address(ini,start-10)==tuple(x-76 for x in vmt),'Different constructor instance layout')
        require('GlobalNameSpace: IReadWriteSync;' in source
                and 'GlobalNameSpace := TMultiReadExclusiveWriteSynchronizer.Create;' in source
                and 'GlobalNameSpace.BeginWrite;' in source and 'GlobalNameSpace := nil;' in source,
                'Different synchronization interface lifecycle')
        space=data_cell('Classes.GlobalNameSpace',ini,63,dict(init_operand=63,final_operands=[36,96,141]))
        require(all(address(fini,off)==space for off in (36,96,141)), 'Different global synchronization cell')
        ctl=v.s.class_identity(c,n,'TMultiReadExclusiveWriteSynchronizer')
        require(address(ini,44)==tuple(x-76 for x in ctl),'Different synchronization implementation VMT')
        callback=named('Classes.ModuleUnload',0x42F434)
        require(address(ini,32)==address(fini,106)==callback
                and 'AddModuleUnloadProc(ModuleUnload);' in source
                and 'RemoveModuleUnloadProc(ModuleUnload);' in source,'Different callback registration pair')
        record(callback,'paired_add_remove_module_callback',symbol='Classes.ModuleUnload')
        for routine,entries,off,va,dest in (
                ('AddModuleUnloadProc',ini,36,0x407474,0x407484),
                ('RemoveModuleUnloadProc',fini,110,0x40747C,0x4074A4)):
            code=tuple(call(pe,a+off) for pe,a in zip(images,entries))
            name='System.'+routine
            installed_row=installed[va]
            require(code[1]==va and code[0] in mapped[1,name.casefold()]
                    and installed_row['map_symbol'].casefold()==name.casefold()
                    and accepted[va]['ranges']==[[va,va+6]],
                    'Different published one-argument unload callback overload')
            left,right=(image_bytes(pe,a,6) for pe,a in zip(images,code))
            c_dest=code[0]+5+int.from_bytes(left[1:5],'little',signed=True)
            require(left[:1]==right[:1]==b'\xe8' and left[-1:]==right[-1:]==b'\xc3'
                    and c_dest in mapped[1,name.casefold()] and c_dest!=code[0]
                    and v.sha(right)==installed_row['baseline_sha256'],
                    'Different retained short unload delegate')
            witness=prove_body(left,code[0],c,right,va,n,{c_dest:dest})
            record(code,'paired_verified_narrow_unload_overload',symbol=name,
                   declaration='procedure '+routine+'(Proc: TModuleUnloadProc);',patches=witness)
        module=data_cell('SysInit.HInstance',fini,26,dict(teardown_operand=26,role='Delphi module handle'))
        require(module[1]==0x8FD668 and 'UnRegisterModuleClasses(HInstance);' in source,
                'Different executable module storage')
        calls(fini,30,named('Classes.UnRegisterModuleClasses',0x4242E8))
        tls=named('SysInit.@GetTls',0x407D4C,'_Unit1.@GetTls')
        require('threadvar' in source and 'GlobalLists: TList;' in source
                and 'FreeAndNil(GlobalLists);' in source,'Different threadvar cleanup')
        calls(fini,69,tls)
        record(tls,'paired_SysInit_threadvar_runtime',symbol='SysInit.@GetTls')
        root=named('Classes.RegisterFindGlobalComponentProc',0x424668)
        for symbol,off,expected in (('FindGlobalComponentProcs',131,0x8FFD20),('SyncList',116,0x8F31C4)):
            require(('FreeAndNil('+symbol+');') in source,'Different explicit teardown '+symbol)
            cell=data_cell('Classes.'+symbol,fini,off,dict(teardown_operand=off))
            require(cell[1]==expected,'Different native Classes storage')
        require(address(root,6)==address(fini,131),'Different global component registry')
        synchronize=named('Classes.TThread.Synchronize',0x42E100) if len(idr['classes.tthread.synchronize'])==1 else None
        candidates=[]
        for cc in mapped[1,'classes.tthread.synchronize']:
            try:
                prior.paired_fields(v,c,n,cc,0x42E100,319)
                candidates.append(cc)
            except (ValueError,IndexError):
                continue
        if synchronize is None:
            cc,=candidates
            synchronize=cc,0x42E100
        require(all(address(synchronize,off)==address(fini,116) for off in (95,115,129))
                and 'if SyncList = nil then' in source and 'SyncList := TList.Create;' in source,
                'Different typed synchronization list readers and initialization')

    if ('synhighlighterpas','initialization') in by:
        r=by['synhighlighterpas','initialization']
        entries=pair(r)
        source=(v.D/'recovered'/r['source']).read_text(encoding='latin1')
        init=source.split('initialization')[-1]
        first=named('SynHighlighterPas.MakeIdentTable',0x8BD5B8,'SynHighlighterPas.sub_008BD5B8')
        register=named('SynEditHighlighter.RegisterPlaceableHighlighter',0x8A1728,
                       'SynEditHighlighter.sub_008A1728')
        require('MakeIdentTable;' in init and 'RegisterPlaceableHighlighter(TSynPasSyn);' in init,
                'Different Pascal highlighter startup')
        calls(entries,9,first)
        calls(entries,19,register)
        reg_start=named('SynEditHighlighter.SynEditHighlighter',0x8A2C3C,'SynEditHighlighter.Initialization')
        lifecycle=installed[reg_start[1]]
        size=lifecycle['size']
        require(accepted[reg_start[1]]['ranges']==[[reg_start[1],reg_start[1]+size]]
                and v.sha(image_bytes(n,reg_start[1],size))==lifecycle['baseline_sha256'],
                'Missing previously installed highlighter list initializer')
        prior.paired_fields(v,c,n,*reg_start,size)
        prior.paired_fields(v,c,n,*register,39)
        require(address(reg_start,22)==address(register,4)==address(register,23),
                'Different placeable highlighter registry object')
        owner=installed[first[1]]
        require(accepted[first[1]]['ranges']==[[first[1],first[1]+owner['size']]]
                and v.sha(image_bytes(n,first[1],owner['size']))==owner['baseline_sha256'],
                'Missing previously installed lexer table initializer')
        prior.paired_fields(v,c,n,*first,owner['size'])
        cell=address(entries,15)
        vmt=v.s.class_identity(c,n,'TSynPasSyn')
        require(cell==tuple(x-76 for x in vmt),'Different highlighter class registration')
        record(cell,'paired_pascal_highlighter_class',class_name='TSynPasSyn')
        record(first,'paired_pascal_lexer_table_init_call',symbol='SynHighlighterPas.MakeIdentTable')
        record(register,'paired_named_highlighter_registration_call',symbol='SynEditHighlighter.RegisterPlaceableHighlighter')

    if ('syneditkeycmds','initialization') in by:
        r=by['syneditkeycmds','initialization']
        entries=pair(r)
        source=(v.D/'recovered'/r['source']).read_text(encoding='latin1')
        require('RegisterIntegerConsts(TypeInfo(TSynEditorCommand), IdentToEditorCommand,' in source
                and 'EditorCommandToIdent);' in source,'Different typed command registration')
        calls(entries,24,named('Classes.RegisterIntegerConsts',0x4244C0))
        for off,label,helper_name,helper_va,va in (
            (10,'EditorCommandToIdent','Classes.IntToIdent',0x424624,0x8A78C4),
            (15,'IdentToEditorCommand','Classes.IdentToInt',0x4245E4,0x8A78B4)):
            code=address(entries,off)
            require(mapped[1,'syneditkeycmds.'+label.casefold()]=={code[0]},'Different command callback MAP')
            require(code[1]==va and address(code,3)[1]==0x8FB4BC,'Different editor command table')
            compiler_helper=named(helper_name,helper_va)
            calls(code,7,compiler_helper)
            prior.paired_fields(v,c,n,*code,13)
            require(label+'(' in source and 'EditorCommandStrs' in source, 'Different source command callback')
            record(code,'paired_command_conversion_callback',symbol=label,operand=off,table_count=100)
        cells=address(entries,20)
        types=tuple(slot(pe,cell) for pe,cell in zip(images,cells))
        marker=b'\x01\x11TSynEditorCommand\x03'+bytes(4)+b'\xff\xff\x00\x00'
        require(all(image_bytes(pe,t,len(marker))==marker for pe,t in zip(images,types)),
                'Different editor command ordinal RTTI')
        record(cells,'paired_editor_command_RTTI_cell',type='TSynEditorCommand',width=4)
    return out
