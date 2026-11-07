"""Ten source readers with owned scalar/vector/scene/list callback models."""
import copy,json,re,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent
read=lambda name:json.loads((EXP/name).read_bytes())


def state():
    keys=set()
    for row in read('layouts.json'):
        if row['unit']=='ResourceProfile':continue
        for f in row['fields']:
            if 'key'in f:keys.add(f['key'])
    keys.update(['NativeSeason','MaxCount','LightStyle','Position','SpotDirection','SpotExponent','SpotCutOff','ConstAttenuation','LinearAttenuation','QuadraticAttenuation','Shining','Ambient','Diffuse','Specular','MainIndex','ShadowIndex','LensFlareIndex','MoonIndex','Attached','BlendingMode'])
    s='''unit ParameterFixtureState;
interface
uses Classes;
var Checks,Mode,Trial,ResetCalls,ZoneLoads,VariationLoads,NodeClears,NodeCopies,QueryLoads,CustomLoads,UniformLoads,LightClears,LightAdds,ReadCalls:Integer;
 ExpectedSelf,ExpectedCustom,ExpectedQueries,ExpectedZones,ExpectedVariations,ExpectedCustomUniforms,ExpectedUniformNames,ExpectedManager:Pointer;
 Root,GroupNode,LightRoot,SceneOwner,SceneContext,CurrentInput:Pointer;
 ChildNodes,LightItems:array[0..2]of Pointer;
procedure Ensure(B:Boolean;const Text:AnsiString);
procedure OwnerCheck(Owner:Pointer);
function KeyCode(const Key:AnsiString):Integer;
function TextValue(Owner:Pointer;const Key,Default:AnsiString):AnsiString;
function IntegerValue(Owner:Pointer;const Key:AnsiString;Default:Integer):Integer;
function SingleValue(Owner:Pointer;const Key:AnsiString;Default:Single):Single;
function BooleanValue(Owner:Pointer;const Key:AnsiString;Default:Boolean):Boolean;
function ChildValue(Owner:Pointer;const Key:AnsiString):Pointer;
implementation
uses SysUtils;
const Keys:array[0..'''+str(len(keys)-1)+']of PChar=(\n'+',\n'.join("'"+k+"'"for k in sorted(keys))+''');
procedure Ensure(B:Boolean;const Text:AnsiString);
begin Inc(Checks);if not B then begin WriteLn('parameter fixture: ',Text,' mode=',Mode);Halt(1);end;end;
procedure OwnerCheck(Owner:Pointer);
begin Ensure((Owner=nil)or(Owner=Root)or(Owner=LightRoot)or(Owner=ChildNodes[0])or(Owner=ChildNodes[1])or(Owner=ChildNodes[2]),'value owner');Inc(ReadCalls);end;
function KeyCode(const Key:AnsiString):Integer;
var I:Integer;begin Result:=0;for I:=0 to High(Keys)do if Key=AnsiString(Keys[I])then begin Result:=I+1;Exit;end;Ensure(False,'unknown key '+Key);end;
function TextValue(Owner:Pointer;const Key,Default:AnsiString):AnsiString;
begin if(Owner<>nil)and(Mode=1)then begin
 if Key='NativeSeason'then Result:='model-season-37'else if(Key='LightStyle')or(Key='BlendingMode')then Result:='unknown-name'else Result:='value:'+Key;
 end else Result:=Default;end;
function IntegerValue(Owner:Pointer;const Key:AnsiString;Default:Integer):Integer;
begin if(Owner<>nil)and(Mode=3)then begin
 if(Key='MaxMapCount')or(Key='MaxBorderCount')then begin Result:=0;Exit;end;
 if Key='MaxCount'then begin Result:=123;Exit;end;end;
 if(Owner<>nil)and(Mode=1)then Result:=KeyCode(Key)*17+Trial-19 else Result:=Default;end;
function SingleValue(Owner:Pointer;const Key:AnsiString;Default:Single):Single;
begin if(Owner<>nil)and(Mode=1)then Result:=KeyCode(Key)+0.125+Trial*0.25 else Result:=Default;end;
function BooleanValue(Owner:Pointer;const Key:AnsiString;Default:Boolean):Boolean;
begin if(Owner<>nil)and(Mode=3)and((Key='OnMap')or(Key='OnBorder'))then Result:=True
 else if(Owner<>nil)and(Mode=1)then Result:=Odd(KeyCode(Key))else Result:=Default;end;
function ChildValue(Owner:Pointer;const Key:AnsiString):Pointer;
begin
 Ensure((Owner=nil)or(Owner=Root)or(Owner=LightRoot),'child owner');
 if(Owner=nil)or(Mode=2)then begin Result:=nil;Exit;end;
 if Key='lights'then Result:=GroupNode else if Key='LightSourceManager'then Result:=LightRoot
 else begin Ensure((Key='Custom')or(Key='Pattern Local Zones')or(Key='Variations')or(Key='CustomUniforms')or(Key='ShaderUniforms'),'child key');Result:=ChildNodes[0];end;
end;
end.
'''
    return s


def models(directory):
    result={'ParameterFixtureState.pas':state()}
    for unit in ['ParameterNative','VectorParameterNative','SkyParameterNative','WaterParameterNative']:
        original=(directory/(unit+'.pas')).read_text(encoding='utf8');interface=original[:original.index('implementation')]
        declarations=re.findall(r'(?m)^(function|procedure) (\w+)([^\n]*);$',interface)
        body='implementation\nuses SysUtils,ParameterFixtureState;\n'
        for kind,name,tail in declarations:
            decl=kind+' '+name+tail+';'
            if name=='ReadText':code='OwnerCheck(Owner);Result:=TextValue(Owner,Key,Default);'
            elif name=='ReadSingle':code='OwnerCheck(Owner);Result:=SingleValue(Owner,Key,Default);'
            elif name=='ReadInteger':code='OwnerCheck(Owner);Result:=IntegerValue(Owner,Key,Default);'
            elif name=='ReadBoolean':code='OwnerCheck(Owner);Result:=BooleanValue(Owner,Key,Default);'
            elif name in ['ReadFloat3','ReadFloat4','ReadVector4','ReadVector2']:
                count=2 if name=='ReadVector2'else 3 if name=='ReadFloat3'else 4
                code='OwnerCheck(Owner);'
                if name!='ReadVector2':code+=f"Ensure(Count={count},'vector dimension');"
                code+='Result:=Default;if(Owner<>nil)and(Mode=1)then begin '
                code+=''.join(f"Result.{c}:=KeyCode(Key)+{i}.125+Trial*0.25;"for i,c in enumerate('XYZW'[:count]))+'end;'
            elif name=='FindChild':code='Result:=ChildValue(Owner,Key);'
            elif name=='ResetTerrainStamp':code="Ensure(Owner=ExpectedSelf,'stamp reset owner');Inc(ResetCalls);"
            elif name=='DecodeSeason':code="if Value='model-season-37'then Result:=37 else begin Ensure(Value='Summer','season input');Result:=13;end;"
            elif name in ['LoadLocalZones','LoadCastleVariations','LoadQueries','LoadCustomUniforms','LoadWaterUniformNames']:
                expected,counter,key={'LoadLocalZones':('ExpectedZones','ZoneLoads','Pattern Local Zones'),'LoadCastleVariations':('ExpectedVariations','VariationLoads','Variations'),'LoadQueries':('ExpectedQueries','QueryLoads',None),'LoadCustomUniforms':('ExpectedCustomUniforms','CustomLoads','CustomUniforms'),'LoadWaterUniformNames':('ExpectedUniformNames','UniformLoads','ShaderUniforms')}[name]
                value='CurrentInput'if key is None else f"ChildValue(CurrentInput,'{key}')"
                code=f"Ensure(Owner={expected},'{name} owner');Ensure(Pointer(Values)={value},'{name} values');Inc({counter});"
            elif name=='ClearNode':code="Ensure(Pointer(Owner)=ExpectedCustom,'custom clear owner');Inc(NodeClears);"
            elif name=='CopyNode':code="Ensure(Pointer(Owner)=ExpectedCustom,'custom copy owner');Ensure(Pointer(Value)=ChildValue(Root,'Custom'),'custom copy source');Ensure(Recursive,'custom recursive');Inc(NodeCopies);"
            elif name=='GetSceneContext':code="Ensure(Owner=SceneOwner,'scene owner');Result:=TNativeSceneContextView(SceneContext);"
            elif name=='TransformVector3':code="Ensure(Owner<>nil,'transform owner');Result.X:=7.25;Result.Y:=8.5;Result.Z:=9.75;"
            elif name=='MakeFloat4Reversed':code='Result.X:=X;Result.Y:=Y;Result.Z:=Z;Result.W:=W;'
            elif name=='MakeFloat2Reversed':code='Result.X:=X;Result.Y:=Y;'
            elif name=='ClearLightSources':code="Ensure(Owner=ExpectedManager,'light clear owner');Inc(LightClears);"
            elif name=='NodeCount':code="Ensure(Pointer(Owner)=GroupNode,'light group count');Result:=3;"
            elif name=='NodeItem':code="Ensure(Pointer(Owner)=GroupNode,'light group item');Ensure((Index>=0)and(Index<3),'light item index');Result:=ChildNodes[Index];"
            elif name=='AddLightSource':code="Ensure(Owner=ExpectedManager,'light add owner');Ensure(LightAdds<3,'light add bound');Result:=TNativeLightSourceView(LightItems[LightAdds]);Inc(LightAdds);"
            elif name=='NameIndex':code='Result:=DefaultIndex;for DefaultIndex:=High(Names)downto 0 do if Names[DefaultIndex]=Value then begin Result:=DefaultIndex;Exit;end;'
            elif name=='ReadMultilineText':code="OwnerCheck(Owner);Ensure(Expand,'multiline flag');Result:=TextValue(Owner,Key,Default);"
            else:raise AssertionError(decl)
            body+=decl+'begin '+code+'end;\n'
        result[unit+'.pas']=interface+body+'end.\n'
    return result


def program():
    layouts=[q for q in read('layouts.json')if q['unit']!='ResourceProfile']
    s='''program ParameterReaderChecks;
{$APPTYPE CONSOLE}
uses Windows,SysUtils,Classes,TerrainUIProfiles,MaterialPlacementProfiles,SkyParameters,WaterParameters,ParameterNative,VectorParameterNative,SkyParameterNative,WaterParameterNative,ParameterFixtureState;
type PCard=^Cardinal;PF3=^TFloat3;PF4=^TFloat4;PF2=^TFloat2;
var I,J,K,Iteration,CaseMode,NilCase:Integer;Input:Pointer;Tokens:array[0..63]of Byte;
 Sky:TNativeSkyView;RawSky:array[-16..251]of Byte;
 Up,Down:TNativeSkyBandView;RawUp,RawDown:array[-16..51]of Byte;
 Stars:TNativeStarsView;RawStars:array[-16..59]of Byte;
 Context:TNativeSceneContextView;RawContext:array[-16..191]of Byte;
 OwnerView:TNativeEnvironmentOwnerView;RawOwner:array[-16..47]of Byte;
 Colors:array[0..3]of TNativeColorView;RawColors:array[0..3,-16..55]of Byte;
 Manager:TLightSourceManagerView;RawManager:array[-16..43]of Byte;
 Lights:array[0..2]of TNativeLightSourceView;RawLights:array[0..2,-16..127]of Byte;
procedure Check(B:Boolean);begin Ensure(B,'parameter source check');end;
procedure Near(A,B:Double);begin Check(Abs(A-B)<0.00001);end;
procedure Check3(const A,B:TFloat3);begin Near(A.X,B.X);Near(A.Y,B.Y);Near(A.Z,B.Z);end;
procedure Check4(const A,B:TFloat4);begin Near(A.X,B.X);Near(A.Y,B.Y);Near(A.Z,B.Z);Near(A.W,B.W);end;
procedure Check2(const A,B:TFloat2);begin Near(A.X,B.X);Near(A.Y,B.Y);end;
function Want3(Owner:Pointer;const Key:AnsiString;const Default:TFloat3):TFloat3;
begin Result:=Default;if(Owner<>nil)and(Mode=1)then begin Result.X:=KeyCode(Key)+0.125+Trial*0.25;Result.Y:=KeyCode(Key)+1.125+Trial*0.25;Result.Z:=KeyCode(Key)+2.125+Trial*0.25;end;end;
function Want4(Owner:Pointer;const Key:AnsiString;const Default:TFloat4):TFloat4;
begin Result:=Default;if(Owner<>nil)and(Mode=1)then begin Result.X:=KeyCode(Key)+0.125+Trial*0.25;Result.Y:=KeyCode(Key)+1.125+Trial*0.25;Result.Z:=KeyCode(Key)+2.125+Trial*0.25;Result.W:=KeyCode(Key)+3.125+Trial*0.25;end;end;
function Want2(Owner:Pointer;const Key:AnsiString;const Default:TFloat2):TFloat2;
begin Result:=Default;if(Owner<>nil)and(Mode=1)then begin Result.X:=KeyCode(Key)+0.125+Trial*0.25;Result.Y:=KeyCode(Key)+1.125+Trial*0.25;end;end;
procedure ResetCounters;
begin ResetCalls:=0;ZoneLoads:=0;VariationLoads:=0;NodeClears:=0;NodeCopies:=0;QueryLoads:=0;CustomLoads:=0;UniformLoads:=0;LightClears:=0;LightAdds:=0;ReadCalls:=0;end;
procedure PrepareGraph;
begin
 Root:=@Tokens[0];GroupNode:=@Tokens[1];LightRoot:=@Tokens[2];SceneOwner:=@Tokens[3];
 for I:=0 to 2 do ChildNodes[I]:=@Tokens[4+I];
 FillChar(RawSky,SizeOf(RawSky),$A5);Sky:=TNativeSkyView(@RawSky[0]);PCard(@RawSky[0])^:=$51525354;
 FillChar(RawUp,SizeOf(RawUp),$A5);Up:=TNativeSkyBandView(@RawUp[0]);PCard(@RawUp[0])^:=$51525354;
 FillChar(RawDown,SizeOf(RawDown),$A5);Down:=TNativeSkyBandView(@RawDown[0]);PCard(@RawDown[0])^:=$51525354;
 FillChar(RawStars,SizeOf(RawStars),$A5);Stars:=TNativeStarsView(@RawStars[0]);PCard(@RawStars[0])^:=$51525354;
 FillChar(RawContext,SizeOf(RawContext),$A5);Context:=TNativeSceneContextView(@RawContext[0]);PCard(@RawContext[0])^:=$51525354;
 FillChar(RawOwner,SizeOf(RawOwner),$A5);OwnerView:=TNativeEnvironmentOwnerView(@RawOwner[0]);PCard(@RawOwner[0])^:=$51525354;
 FillChar(RawManager,SizeOf(RawManager),$A5);Manager:=TLightSourceManagerView(@RawManager[0]);PCard(@RawManager[0])^:=$51525354;
 OwnerView.SceneRoot:=SceneOwner;Context.Sky:=Sky;SceneContext:=Context;Sky.Up:=Up;Sky.Down:=Down;Sky.Stars:=Stars;Sky.ScaleTransform:=@Tokens[8];Sky.Visible:=True;Sky.Active:=False;
 Sky.FocalLength:=3.25;Sky.SceneScaleX:=4.25;Sky.SceneScaleY:=5.25;
 Up.StartAngle:=1.125;Up.StopAngle:=2.125;Up.Slices:=11;Up.Stacks:=12;Up.StartAngleUV:=3.125;Up.StopAngleUV:=4.125;
 Down.StartAngle:=5.125;Down.StopAngle:=6.125;Down.Slices:=13;Down.Stacks:=14;Down.StartAngleUV:=7.125;Down.StopAngleUV:=8.125;
 Stars.Visible:=True;Stars.Active:=False;Stars.Twinkle:=True;Stars.Radius:=9.125;Stars.MaxStarsCount:=15;Stars.StartHour:=16;Stars.EndHour:=17;
 for I:=0 to 3 do begin
 FillChar(RawColors[I],SizeOf(RawColors[I]),$A5);Colors[I]:=TNativeColorView(@RawColors[I,0]);PCard(@RawColors[I,0])^:=$51525354;
 Colors[I].Value.X:=I+0.125;Colors[I].Value.Y:=I+0.25;Colors[I].Value.Z:=I+0.5;Colors[I].Value.W:=I+0.75;
 end;Up.StartColor:=Colors[0];Up.StopColor:=Colors[1];Down.StartColor:=Colors[2];Down.StopColor:=Colors[3];
 for I:=0 to 2 do begin
 FillChar(RawLights[I],SizeOf(RawLights[I]),$A5);Lights[I]:=TNativeLightSourceView(@RawLights[I,0]);PCard(@RawLights[I,0])^:=$51525354;LightItems[I]:=Lights[I];
 Lights[I].Position:=Colors[0].Value;Lights[I].SpotDirection:=Colors[1].Value;Lights[I].Ambient:=Colors[0].Value;Lights[I].Diffuse:=Colors[1].Value;Lights[I].Specular:=Colors[2].Value;
 Lights[I].SpotExponent:=1.25;Lights[I].SpotCutOff:=2.25;Lights[I].ConstAttenuation:=3.25;Lights[I].LinearAttenuation:=4.25;Lights[I].QuadraticAttenuation:=5.25;Lights[I].Shining:=True;Lights[I].LightStyle:=I;
 end;Manager.MainIndex:=7;Manager.ShadowIndex:=8;Manager.LensFlareIndex:=9;Manager.MoonIndex:=10;Manager.Attached:=True;
 for I:=0 to 2 do LightStyleNames[I]:='light-style-'+IntToStr(I);for I:=0 to 5 do BlendModeNames[I]:='blend-mode-'+IntToStr(I);
end;
'''
    booleans={'TTerrainStampProfileView','TTerrainPatternProfileView','TDecalPlacementProfileView'}
    unconditional={'TMaterialParameterView','TWaterParameterView'}
    for row in layouts:
        cls=row['class_name'];extent=row['extent'];fields=row['fields'];s+=f'procedure Test{cls};\nvar V:{cls};Raw:array[-16..{extent+15}]of Byte;Before:array[0..{extent-1}]of Byte;\nbegin PrepareGraph;\n'
        s+=f'FillChar(Raw,SizeOf(Raw),$A5);V:={cls}(@Raw[0]);PCard(@Raw[0])^:=$51525354;\n'
        for f in fields:
            name,typ,off=f['name'],f['type'],f['offset']
            if typ=='AnsiString':s+=f" PCard(@Raw[{off}])^:=0;V.{name}:='seed:{name}';\n"
            elif typ in ['TFloat2','TFloat3','TFloat4']:
                for i,c in enumerate('XYZW'[:int(typ[-1])]):s+=f' V.{name}.{c}:=Trial+{i}.25;\n'
            else:
                value=dict(Integer='31+Trial',Single='1.25+Trial',Boolean='True',Byte='4'if name=='BlendingMode'else'2',Pointer='@Tokens[20]',TOpaqueValueMap='ParameterNative.TOpaqueValueMap(@Tokens[21])',TNativeEnvironmentOwnerView='OwnerView',TLightSourceManagerView='Manager')[typ]
                s+=f' V.{name}:={value};\n'
        s+=' Move(Raw[0],Before,SizeOf(Before));ExpectedSelf:=V;ExpectedManager:=Manager;\n'
        if cls=='TLightSourceManagerView':s+=' ExpectedManager:=V;\n'
        for key,name in [('ExpectedCustom','Custom'),('ExpectedQueries','Queries'),('ExpectedZones','LocalZones'),('ExpectedVariations','Variations'),('ExpectedCustomUniforms','CustomUniforms'),('ExpectedUniformNames','ShaderUniforms')]:
            if any(f['name']==name for f in fields):s+=f' {key}:=Pointer(V.{name});\n'
        s+=' ResetCounters;if NilCase=1 then Input:=nil else Input:=Root;CurrentInput:=Input;\n'
        s+=(' Check(V.LoadFromValues(Input)=(Input<>nil));\n'if cls in booleans else' V.LoadFromValues(Input);\n')
        if cls not in unconditional:s+=' if Input=nil then begin for I:=0 to High(Before)do Check(Raw[I]=Before[I]);end else begin\n'
        for f in fields:
            name,typ,off=f['name'],f['type'],f['offset']
            if typ in ['Pointer','TOpaqueValueMap','TNativeEnvironmentOwnerView','TLightSourceManagerView']:s+=f' Check(PCard(@Raw[{off}])^=PCard(@Before[{off}])^);\n';continue
            if name=='NativeSeason':s+=" if Mode=1 then Check(V.NativeSeason=37)else Check(V.NativeSeason=13);\n";continue
            if name=='BlendingMode':s+=' Check(V.BlendingMode=4);\n';continue
            default=f.get('default',name)
            if default==name:
                if typ=='AnsiString':default=f"'seed:{name}'"
                elif typ in ['TFloat2','TFloat3','TFloat4']:default=f"PF{typ[-1]}(@Before[{off}])^"
                else:default={'Integer':'31+Trial','Single':'1.25+Trial','Boolean':'True'}[typ]
            key=f.get('key',name)
            if typ in ['TFloat2','TFloat3','TFloat4']:
                s+=f" Check{typ[-1]}(V.{name},Want{typ[-1]}(Input,'{key}',{default}));\n"
            elif typ=='Single':s+=f" Near(V.{name},SingleValue(Input,'{key}',{default}));\n"
            elif typ=='AnsiString':s+=f" Check(V.{name}=TextValue(Input,'{key}',{default}));\n"
            elif typ=='Boolean':s+=f" Check(V.{name}=BooleanValue(Input,'{key}',{default}));\n"
            elif typ=='Integer':
                if cls=='TTerrainPatternProfileView'and name in ['MaxMapCount','MaxBorderCount']:s+=f" if Mode=3 then Check(V.{name}=123)else Check(V.{name}=IntegerValue(Input,'{key}',{default}));\n"
                else:s+=f" Check(V.{name}=IntegerValue(Input,'{key}',{default}));\n"
        if cls=='TTerrainPatternProfileView':s+=' Check(ZoneLoads=1);\n'
        if cls=='TCastlePlacementProfileView':s+=' Check(VariationLoads=1);\n'
        if cls in ['TUIQueryProfileView','TUIWindowProfileView']:s+=' Check(NodeClears=1);Check(NodeCopies=1);\n'
        if cls=='TUIWindowProfileView':s+=' Check(QueryLoads=1);\n'
        if cls=='TWaterParameterView':s+=' Check(CustomLoads=1);Check(UniformLoads=Ord((Input<>nil)and(Mode<>2)));\n'
        if cls in ['TLightSourceManagerView','TEnvironmentSkyProfileView']:
            s+=' Check(LightClears=Ord(Mode<>2));\n'if cls=='TEnvironmentSkyProfileView'else' Check(LightClears=1);\n'
            s+=' Check(LightAdds=3*Ord(Mode<>2));\n'
            s+=' for I:=0 to LightAdds-1 do begin Check(Lights[I].LightStyle=I);Check4(Lights[I].Position,Want4(ChildNodes[I],\'Position\',Colors[0].Value));Check4(Lights[I].Specular,Want4(ChildNodes[I],\'Specular\',Colors[2].Value));end;\n'
        if cls not in unconditional:s+=' end;\n'
        if cls=='TTerrainStampProfileView':s+=' Check(ResetCalls=1);\n'
        for f in fields:s+=f" Check(Cardinal(@V.{f['name']})-Cardinal(V)={f['offset']});\n"
        known={i for f in fields for i in range(f['offset'],f['offset']+f['width'])}|set(range(4))
        for i in range(4,extent):
            if i not in known:s+=f' Check(Raw[{i}]=$A5);\n'
        s+=f' Check(PCard(@Raw[0])^=$51525354);for I:=-16 to -1 do Check(Raw[I]=$A5);for I:={extent} to {extent+15}do Check(Raw[I]=$A5);\n'
        for f in fields:
            if f['type']=='AnsiString':s+=f" V.{f['name']}:='';\n"
        s+='end;\n'
    s+='begin for Iteration:=0 to 7 do for CaseMode:=0 to 3 do for NilCase:=0 to 1 do begin Trial:=Iteration;Mode:=CaseMode;\n'+'\n'.join(' Test'+q['class_name']+';'for q in layouts)+'\n end;\n WriteLn(\'{"checks":\',Checks,\',"parameter_methods":10,"explicit_models":true}\');\nend.\n'
    assert max(map(len,s.splitlines()))<1000
    return s


def run(out,cfg,compiler):
    directory=out/'pascal-scene-resource-parameters'
    for name,value in models(directory).items():(directory/name).write_bytes(value.encode())
    (directory/'ParameterReaderChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='ParameterReaderChecks.dpr',output_image='ParameterReaderChecks.exe');compiler(out,settings)
    value=subprocess.run([str(directory/'build/ParameterReaderChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=30)
    assert value.returncode==0,(value.stdout,value.stderr)
    return dict(**json.loads(value.stdout),scope='Ten actual source readers; owned borrowed buffers, offsets/guards, nil/default/override/fallback/absent-child data, typed float2/3/4 values, sky native-default graph and three light nodes. Parser/converters/list/state/native scene access are explicit models; no engine/GPU/native owning lifetime, exception unwinding or game.')
