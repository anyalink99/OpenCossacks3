"""Connect stock path removal and both TCustomImageList.Draw overloads."""
from address_link import image_bytes, relocation_types
from runtime_slots import call, slot


def path_owner(v, helper, c, n, mapped, idr, row, installed, accepted):
    require = helper.require
    va, ca = row['va'], row['compiled_va']
    require(va == 0x411B58 and idr['sysutils.sub_00411b58'] == {va} and row['size'] == 55,
            'Different SysUtils trailing delimiter routine extent')
    begin, following = 0x411B18, 0x411B90
    prior = installed[begin]
    include, = mapped[1,'sysutils.includetrailingpathdelimiter']
    end, = mapped[1,'sysutils.ansipos']
    require(idr['sysutils.includetrailingpathdelimiter'] == {begin} and idr['sysutils.ansipos'] == {following}
            and accepted[begin]['ranges'] == [[begin, begin + prior['size']]]
            and v.sha(image_bytes(n,begin,prior['size'])) == prior['baseline_sha256']
            and begin + prior['size'] <= va < following and include < ca < end,
            'Different named neighbor sequence in both Pascal layouts')
    use = 0x8CFCAC
    require(idr['debug.sub_008cfcac'] == {use} and idr['sysutils.extractfilepath'] == {0x40D0A4}
            and call(n,use+73) == 0x40D0A4 and call(n,use+84) == va and
            image_bytes(n,use+78,6) == bytes.fromhex('8b45ec8d55f0'),
            'Different AnsiString path and result ABI on the native caller')
    return dict(kind='paired_SysUtils_MAP_neighbors_and_path_receiver',
                named_native_neighbors=(begin,following),named_compiled_neighbors=(include,end),
                preceding_digest=prior['baseline_sha256'],typed_call_at=use+84,
                path_producer=0x40D0A4, input_register='eax',hidden_result_register='edx')


def image_overloads(v, helper, c, n, mapped, idr, source, candidates):
    require=helper.require
    rows={r['va']:r for r in candidates}
    basic,styled=rows[0x47ECB0],rows[0x47ECD4]
    name='imglist.tcustomimagelist.draw'
    require(idr[name]==set(rows) and mapped[1,name]=={r['compiled_va'] for r in rows.values()} and
            'ADrawingStyle: TDrawingStyle; AImageType: TImageType; Enabled: Boolean);' in source and
            'Draw(Canvas, X, Y, Index, DrawingStyle, ImageType, Enabled);' in source,
            'Different two Delphi ImageList overloads')
    roots=(basic['compiled_va'],basic['va']), (styled['compiled_va'],styled['va'])
    for pe, base, dest in zip((c,n), *roots):
        require(call(pe,base+24)==dest and image_bytes(pe,base+31,3)==b'\xc2\x0c\x00'
                and image_bytes(pe,dest+73,3)==b'\xc2\x14\x00',
                'Different register call chain or stack cleanup for overloaded Draw')
    owners={r['va']:dict(kind='paired_overloaded_draw_stack_and_direct_call',source=r['source']['declaration'],
                        basic_addresses=roots[0],styled_addresses=roots[1],direct_call_offset=24,
                        callee_pop=width)
              for r,width in ((basic,12),(styled,20))}
    known={roots[1]:owners[styled['va']]}
    expected=(
        (36,'DrawingStyles', '02000000040000000000000001000000','TDrawingStyle'),
        (48,'Images','0000000010000000','TImageType'),
    )
    for offset,label,raw,dtype in expected:
        payload=bytes.fromhex(raw)
        require(label+': array['+dtype+']' in source,'Different exact typed ImageList table declaration')
        targets=[]
        for pe,at in zip((c,n),roots[1]):
            target=slot(pe,at+offset)
            rel=relocation_types(pe)
            require(image_bytes(pe,target,len(payload))==payload and
                    not any(p in rel for p in range(target,target+len(payload))),
                    'Different complete ImageList style or type table payload')
            targets.append(target)
        require(mapped[2,'imglist.'+label.casefold()]=={targets[0]},'Different ImageList data MAP symbol')
        known[tuple(targets)]=dict(kind='paired_typed_ImgList_DWORD_table',enum=dtype,declared_name=label,
                                    payload=raw,offset=offset,element_width=4)
    return known,owners
