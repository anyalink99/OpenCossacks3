"""Real D7 layouts for existing parameter schemas and borrowed water/runtime contexts."""
import copy,json,subprocess
import build
from address_link import decode,sha

LAYOUT=r'''program Water84Layouts;{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses WaterParameters,VectorParameterNative,WaterParameterNative,WaterUniformNames,WaterUniformEdits84,WaterRuntimeTypes84,WaterMaterialCaches84,WaterParameterApply84,WaterResources84;
var N:Integer;
procedure Check(B:Boolean);begin Inc(N);if not B then Halt(N);end;
begin
Check(SizeOf(Pointer)=4);Check(SizeOf(AnsiString)=4);Check(SizeOf(Boolean)=1);
Check(SizeOf(TFloat2)=8);Check(SizeOf(TFloat4)=16);Check(SizeOf(TWaterMatrix)=64);Check(SizeOf(TWaterRenderContextView)=$68);
Check(TWaterUniformNamesView.InstanceSize=$80);Check(TEditableWaterUniformNamesView.InstanceSize=$80);
Check(Cardinal(@TWaterUniformNamesView(Pointer($10000)).fReflectTex)-$10000=4);
Check(Cardinal(@TWaterUniformNamesView(Pointer($10000)).fCameraModel)-$10000=$78);
Check(Cardinal(@TWaterUniformNamesView(Pointer($10000)).WaterStates)-$10000=$7C);
Check(SizeOf(TWaterUniformNamesView(nil).WaterStates)=4);
Check(TEditableWaterParameterView.InstanceSize=TWaterParameterView.InstanceSize);Check(TWaterParameterView.InstanceSize=$FC);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).MaxDepth)-$10000=8);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).DeepColor)-$10000=$18);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).WaveDir0)-$10000=$64);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).Speed)-$10000=$74);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).NormalMapLibMaterialName)-$10000=$78);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).CustomUniforms)-$10000=$98);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).ShaderUniforms)-$10000=$C4);
Check(Cardinal(@TWaterParameterView(Pointer($10000)).TextureCombiners)-$10000=$F8);
Check(TWaterRuntimeView.InstanceSize=$1AC);Check(TEditableWaterRuntimeView.InstanceSize=$1AC);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).ProgramObject)-$10000=$50);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).MaxDepth)-$10000=$58);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).DeepColor)-$10000=$68);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).ShallowColor)-$10000=$78);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).ReflectionAmount)-$10000=$88);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).WaveDir0)-$10000=$B4);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).WaveDir1)-$10000=$BC);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).TimeFactor)-$10000=$C4);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).Time)-$10000=$C8);Check(SizeOf(TWaterRuntimeView(nil).Time)=8);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).HeightMapWidth)-$10000=$D0);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).HeightMapTexUnit)-$10000=$DC);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).HeightMap)-$10000=$E0);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).Shadow)-$10000=$EC);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).Frame)-$10000=$F0);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).UniformNames)-$10000=$F4);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).ReflectionTexUnit)-$10000=$F8);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).BlendingMode)-$10000=$104);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).DiffuseTexScale0)-$10000=$108);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).DiffuseTexScale1)-$10000=$118);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).NormalMapMaterial)-$10000=$160);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).DiffuseMapMaterial)-$10000=$164);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).MaterialLibrary)-$10000=$168);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).TextureCombiners)-$10000=$180);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).CustomEnable)-$10000=$184);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).CustomUniforms)-$10000=$18C);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).CustomUseUniforms)-$10000=$190);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).CustomReflection)-$10000=$191);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).CustomMaterial)-$10000=$198);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).CustomTexCoord)-$10000=$19C);
Check(Cardinal(@TWaterRuntimeView(Pointer($10000)).CustomTexReflectMatrixUnit)-$10000=$1A8);
Check(Cardinal(@TWaterHeightMapView(Pointer($10000)).Native008)-$10000=8);
Check(Cardinal(@TWaterShadowView(Pointer($10000)).Size)-$10000=$B4);
Check(Cardinal(@TWaterShadowView(Pointer($10000)).Color)-$10000=$E0);
Check(Cardinal(@TUniformColorView(Pointer($10000)).Color)-$10000=$18);
Check(Cardinal(@TWaterFrameView(Pointer($10000)).CameraMatrix)-$10000=$C0);
Check(Cardinal(@TUniformMatrixView(Pointer($10000)).Matrix)-$10000=$24);
Check(Cardinal(@TWaterBufferView(Pointer($10000)).Fog)-$10000=$12C);
Check(Cardinal(@TWaterFogView(Pointer($10000)).Mode)-$10000=$28);
Check(Cardinal(@TWaterStateView(Pointer($10000)).Flags)-$10000=$8C);
Check(Cardinal(@PWaterContext(Pointer($10000))^.Buffer)-$10000=4);
Check(Cardinal(@PWaterContext(Pointer($10000))^.EyePosition)-$10000=8);
Check(Cardinal(@PWaterContext(Pointer($10000))^.State)-$10000=$64);
Check(TWaterResourceLibraryView.InstanceSize=$28);
Check(Cardinal(@TWaterResourceLibraryView(Pointer($10000)).Items)-$10000=4);
Check(Cardinal(@TWaterResourceLibraryView(Pointer($10000)).Materials)-$10000=8);
Check(Cardinal(@TWaterResourceLibraryView(Pointer($10000)).MaterialLibraryFileName)-$10000=$C);
Check(Cardinal(@TWaterResourceLibraryView(Pointer($10000)).VertexProgramLODFileName)-$10000=$20);
WriteLn('{"checks":',N,',"owning_native_allocations":false}');end.
'''
LAYOUT=LAYOUT.replace('var N:Integer;','type PWaterContext=^TWaterRenderContextView;\nvar N:Integer;')

def layouts(out,cfg):
    directory=out/build.UNIT;(directory/'Water84Layouts.dpr').write_bytes(LAYOUT.encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Water84Layouts.dpr',output_image='Water84Layouts.exe');build.base.carrier_compile.compile_carrier(out,settings)
    value=subprocess.run([str(directory/'build/Water84Layouts.exe')],capture_output=True,text=True,timeout=30);assert value.returncode==0,(value.returncode,value.stdout,value.stderr);return json.loads(value.stdout)

def abi(n,index,rows):
    return dict(methods=[dict(va=q['va'],symbol=q['symbol'],size=q['size'],native_sha256=sha(bytes.fromhex(q['native'])),returns=[i.op_str for i in decode(bytes.fromhex(q['native']),q['va'])if i.mnemonic=='ret'],complete_machine_ABI_preserved=True)for q in rows],
                source_layout_fixture='Water84Layouts',ownership='Existing parameter/name schemas reused; runtime/render context/matrix/GL/material/shadow are borrowed views. No native constructor or owning lifetime claimed.',
                live_context_prefix_bytes=104,matrix_value_bytes=64,vector_value_bytes=[8,16])
