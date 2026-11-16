"""Fresh static Pascal/MAP/CFG/replay proofs; never executes generated code."""
import bisect,copy,importlib.util,json,sys,shutil
import capstone
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent; D=EXP.parents[1]; ROOT=D.parent
spec=importlib.util.spec_from_file_location('_diagnostics_cursor',D/'experiments/gui-cursor-scalars/build.py')
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
base=old.base; prior=old.prior
spec=importlib.util.spec_from_file_location('_diagnostics_nested',D/'experiments/save-replay-10/scalar_result_bounds.py')
nested=importlib.util.module_from_spec(spec);spec.loader.exec_module(nested)
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-script-diagnostics'; MODULE='script-diagnostics-20261116'
API={
 'DsCodegen.TInstructionStreamView.RecordSymbol':0x52e3e4,
 'DsLocations.TScriptSymbolView.AssignAddress':0x51fb6c,
 'DsSourceFiles.TScriptSourceView.AssignMergedSource':0x709724,
 'DsSourceFiles.IncludeFileName':0x709800,
 'DsCodegen.TLinkerView.Link':0x52e7bc,
 'DsDebugger.SetDebugger':0x51b69c,
 'DsDebugger.GetDebugger':0x51b6e8,
 'DsLocations.TTokenView.Clear':0x517300,
 'DsLocations.TTokenView.AssignToken':0x51732c,
 'DsLocations.TTokenizerView.SetSource':0x517400,
 'DsLocations.TTokenizerView.Advance':0x517c98,
 'DsLocations.TProgramView.AttachSource':0x51f804,
 'DsLocations.TProgramView.DetachCompileInfo':0x51f828,
 'DsLocations.TProgramView.RootProgram':0x51d710,
 'DsLocations.TWatcherView.ProgramObject':0x51b760,
 'DsLocations.TManagerView.ReportError':0x534ed0,
 'DsLocations.TManagerView.CompileOptions':0x706508,
 'DsLocations.TManagerView.CompileText':0x70653c,
 'DsCodegen.TCompilerView.CurrentObject':0x52f550,
 'DsCodegen.TCompilerView.HasProgram':0x52f5a8,
 'DsCodegen.TCompilerView.EmitLocation':0x534988,
 'DsCodegen.TInstructionStreamView.EmitByte':0x52e2c0,
 'DsCodegen.TInstructionStreamView.Finish':0x52e2f0,
 'DsCodegen.SetImmediate':0x51b4dc,
 'DsCodegen.ClearArgument':0x51b584,
 'DsCodegen.ClearCommand':0x5290bc,
}
TARGETS={
 'DsCodegen.IsProgramSymbolNative':0x51f238,
 'DsCodegen.IsLabelSymbolNative':0x51f3ac,
 'System.@DynArrayHigh':0x406b7c,
 'System.@DynArraySetLength':0x406d50,
 'DsCodegen.TCommandStreamView.EmitDebugPointNative':0x52ad2c,
 'DsSourceFiles.TScriptSourceView.ChangedNative':0x70ea28,
 'DsCodegen.TInstructionStreamView.CreateNative':0x52d984,
 'DsCodegen.TLinkerView.PrepareSymbolsNative':0x52e8cc,
 'DsCodegen.TLinkerView.PrepareCodeNative':0x52e908,
 'DsCodegen.TLinkerView.AssignFrameOffsetsNative':0x52e944,
 'DsCodegen.TLinkerView.FinalizeProgramsNative':0x52e890,
 'DsCodegen.TLinkerView.ResetProgramsNative':0x52e97c,
 'RegExpr.TRegExpr.Create':0x4ab874,
 'RegExpr.TRegExpr.SetExpression':0x4ab9ec,
 'RegExpr.TRegExpr.GetMatch':0x4abb24,
 'RegExpr.TRegExpr.Exec':0x4aebfc,
 'RegExpr.TRegExpr.ExecNext':0x4aeda0,
 'System.@LStrAddRef':0x4058b0,
 'System.@IntfCopy':0x407634,
 'System.@IntfClear':0x40761c,
 'System.@IntfAddRef':0x407690,
 'System.TObject.Free':0x404574,
 'DsCodegen.TArgument.ResetNative':0x51b584,
 'DsLocations.TManagerView.CompileNative':0x534f30,
 'DsCodegen.TCompilerView.CurrentProgramNative':0x52f560,
 'DsCodegen.TInstructionStreamView.GrowNative':0x52dfe4,
 'DsCodegen.TInstructionStreamView.ResolveNative':0x52e454,
 'DsCodegen.TInstructionStreamView.EncodeNative':0x52da48,
 'DsCodegen.TInstructionStreamView.RelocateNative':0x52de34,
 'DsCodegen.ClearRegisterNative':0x51b298,
 'DsCodegen.ClearMemoryNative':0x51b52c,
 'DsCodegen.ClearImmediateNative':0x51b4cc,
 'DsCodegen.ClearStreamStateNative':0x52d820,
 'Types.Point':0x407e5c,
 'SysUtils.Format':0x40ddf8,
 'System.@LStrAsg':0x405454,
 'System.@LStrClr':0x405400,
 'System.@HandleFinally':0x404d1c,
}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='ScriptDiagnosticsProbe.dpr',output_image='ScriptDiagnosticsProbe.dll')
 cfg['unit_directories']=['pascal-regex']
 out=ROOT/'.local/script-diagnostics';out.mkdir(exist_ok=True)
 src=out/UNIT;src.mkdir(exist_ok=True)
 (out/'pascal-regex').mkdir(exist_ok=True)
 shutil.copy2(D/'recovered/pascal-regex/RegExpr.pas',out/'pascal-regex/RegExpr.pas')
 for p in (D/'recovered'/UNIT).glob('*'):
  if p.suffix in ('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg)
 text=(src/'build/ScriptDiagnosticsProbe.map').read_text()
 entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])}
 symbols={}
 for u in ['DsLocations','DsCodegen','DsDebugger','DsSourceFiles']:symbols.update(code_symbols(text,c,u,allow_methods=True))
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items() if k in names}
 bindings[names['DsDebugger.Debugger']]=0x902f64
 prior.class_reference(c,n,dict(class_name='TInstructionStreamView',native_cell=0x52d908,native_owning_extent=80,native_class='TX64_InstrStream',source_borrowed_prefix=80),bindings)
 prior.class_reference(c,n,dict(class_name='TRegExpr',native_cell=0x4aac98,native_owning_extent=336,native_class='TRegExpr',source_borrowed_prefix=336),bindings)
 # Typed interface RTTI: name, kind, no GUID, 3 declared register methods.
 marker=b'\x0f\x0bIDSDebugger';positions=[i for i in range(len(c.__data__)) if c.__data__.startswith(marker,i)]
 assert len(positions)==1
 ti=c.OPTIONAL_HEADER.ImageBase+c.get_rva_from_offset(positions[0]);bindings[ti-4]=0x51b664;bindings[ti]=0x51b668
 assert image_bytes(c,ti-4,4)==ti.to_bytes(4,'little')
 assert image_bytes(n,0x51b664,4)==(0x51b668).to_bytes(4,'little')
 assert image_bytes(c,ti,13)==image_bytes(n,0x51b668,13)==marker
 assert image_bytes(c,ti+17,17)==image_bytes(n,0x51b668+17,17)==bytes(17)
 # Named unmanaged dynamic symbol records: 12-byte elements; no managed element type.
 marker=b'\x11\x0cTCodeSymbols';data=bytes(c.__data__);positions=[i for i in range(len(data))if data.startswith(marker,i)];assert len(positions)==1
 array_ti=c.OPTIONAL_HEADER.ImageBase+c.get_rva_from_offset(positions[0]);bindings[array_ti-4]=0x52d8e0
 assert image_bytes(c,array_ti-4,4)==array_ti.to_bytes(4,'little')
 assert image_bytes(n,0x52d8e0,4)==(0x52d8e4).to_bytes(4,'little')
 assert image_bytes(c,array_ti+14,16)==image_bytes(n,0x52d8e8,16)==bytes.fromhex('0c00000000000000ffffffff00000000')
 starts=sorted(map(int,index['ranges']));rows=[];failed=[]
 for symbol,va in API.items():
  try:
   at=names[symbol];upper=starts[bisect.bisect_right(starts,va)]
   if va==0x51f804:upper=0x51f828
   if va==0x51fb6c:upper=0x51fb94
   if va in (0x51d010,0x51d0c4,0x51d174):
    upper={0x51d010:0x51d0c4,0x51d0c4:0x51d174,0x51d174:0x51d224}[va]
    code,cg=nested.bounded(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'],2)
    raw,ng=nested.bounded(n,va,upper,0x404d1c,2)
   else:
    code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
    raw,ng=prior.bound(n,va,upper,0x404d1c)
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'].get(str(va),{}).get('chunks',[])
   indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,
    code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']] if cg['frames'] else [],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except (ValueError,AssertionError,KeyError) as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e)))
   print('DEFER',symbol,str(e),flush=True)
   if symbol in names:
    at=names[symbol];raw=image_bytes(c,at,min(1800,symbols[at]['upper_bound']-at))
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in md.disasm(raw,at)))
 assert not failed, failed
 report=dict(module=MODULE,functions=rows,deferred=failed,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},
  sources={p.name:sha(p.read_bytes()) for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
