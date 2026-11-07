"""Actual source methods with owned buffers and explicit parser/converter models."""
import copy,json,re,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent
read=lambda name:json.loads((EXP/name).read_bytes())

STATE='''unit ProfileFixtureState;
interface
uses Classes;
var Mode,Creates,Frees,Loads,Items,Counts,Clears,RiverLoads,FlagReads:Integer;
 ExpectedUI,ExpectedRiver:Pointer;LastState,OldState:AnsiString;
function TextValue(const Key,Default:AnsiString):AnsiString;
function IntegerValue(const Key:AnsiString;Default:Integer):Integer;
function SingleValue(const Key:AnsiString;Default:Single):Single;
function BooleanValue(const Key:AnsiString;Default:Boolean):Boolean;
implementation
function TextValue(const Key,Default:AnsiString):AnsiString;
begin if Mode=1 then Result:='value:'+Key else Result:=Default;end;
function IntegerValue(const Key:AnsiString;Default:Integer):Integer;
begin if Mode=1 then Result:=Length(Key)*17-19 else Result:=Default;end;
function SingleValue(const Key:AnsiString;Default:Single):Single;
begin if Mode=1 then Result:=Length(Key)+0.125 else Result:=Default;end;
function BooleanValue(const Key:AnsiString;Default:Boolean):Boolean;
begin if Mode=1 then Result:=Odd(Length(Key)) else Result:=Default;end;
end.
'''


def models(directory):
    source=(directory/'ProfileNative.pas').read_text(encoding='utf8')
    source=source[:source.index('implementation')]
    source=source.replace('constructor Create;','constructor Create;\n destructor Destroy;override;')
    source+='''implementation
uses SysUtils,ProfileFixtureState;
constructor TNativeProfileDocument.Create;begin inherited Create;Inc(Creates);end;
destructor TNativeProfileDocument.Destroy;begin Inc(Frees);inherited Destroy;end;
function TNativeProfileDocument.LoadStream(Stream:TStream):Boolean;
begin Inc(Loads);if Stream=nil then raise Exception.Create('unexpected nil stream');Result:=Mode<>4;end;
function TNativeProfileDocument.Count:Integer;
begin Inc(Counts);if Mode=3 then Result:=0 else Result:=1;end;
function TNativeProfileDocument.Item(Index:Integer):TOpaqueValueMap;
begin Inc(Items);if Index<>0 then raise Exception.Create('document index');
 if Mode=3 then Result:=nil else Result:=TOpaqueValueMap($11223344);end;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
begin if Owner<>TOpaqueValueMap($11223344)then raise Exception.Create('value owner');Result:=TextValue(Key,Default);end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
begin if Owner<>TOpaqueValueMap($11223344)then raise Exception.Create('value owner');Result:=SingleValue(Key,Default);end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
begin if Owner<>TOpaqueValueMap($11223344)then raise Exception.Create('value owner');Result:=IntegerValue(Key,Default);end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
begin if Owner<>TOpaqueValueMap($11223344)then raise Exception.Create('value owner');Result:=BooleanValue(Key,Default);end;
function GetStateMachineFileName(Owner:Pointer):AnsiString;
begin if Owner<>ExpectedUI then raise Exception.Create('state getter owner');Result:=OldState;end;
procedure SetStateMachineFileName(Owner:Pointer;const Value:AnsiString);
begin if Owner<>ExpectedUI then raise Exception.Create('state setter owner');LastState:=Value;end;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;
begin if(Owner<>TOpaqueValueMap($11223344))or(Key<>'RiverColors')then raise Exception.Create('river child');
 if Mode=2 then Result:=nil else Result:=TOpaqueValueMap($22334455);end;
procedure LoadRiverColours(Owner:TNativeRiverColourList;Values:TOpaqueValueMap);
begin if(Pointer(Owner)<>ExpectedRiver)or(Values<>TOpaqueValueMap($22334455))then raise Exception.Create('river load');Inc(RiverLoads);end;
end.
'''
    water=(directory/'WaterNameNative.pas').read_text(encoding='utf8');water=water[:water.index('implementation')]
    water+='''implementation
uses SysUtils,ProfileFixtureState;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
begin if Owner<>TOpaqueValueMap($11223344)then raise Exception.Create('water owner');Result:=TextValue(Key,Default);end;
procedure ReadNamedFlags(Owner:TOpaqueValueMap;const Key:AnsiString;Names:array of AnsiString;var Flags;Size:Integer);
begin
 if(Owner<>TOpaqueValueMap($11223344))or(Key<>'fWaterStates')or(Size<>4)or(High(Names)<>29)then raise Exception.Create('flag ABI');
'''
    for i,row in enumerate(read('water-state-names.json')):
        water+=f" if Names[{i}]<>'{row['text']}'then raise Exception.Create('flag name {i}');\n"
    water+=" Inc(FlagReads);if Mode=1 then Cardinal(Flags):=$15555555;\nend;\nend.\n"
    return {'ProfileNative.pas':source,'WaterNameNative.pas':water,'ProfileFixtureState.pas':STATE}


def program():
    layouts=read('layouts.json');schema=read('schema-inputs.json')
    ops={layouts[0]['class_name']:[q['source']for q in schema['ui_operations']],layouts[1]['class_name']:[q['source']for q in schema['map_operations']]}
    ops.update({q['class_name']:q['operations']for q in schema['scene_operations']})
    s='''program SceneProfileChecks;
{$APPTYPE CONSOLE}
uses Windows,SysUtils,Classes,UIProfiles,MapGenerationProfiles,SceneProfiles,WaterUniformNames,ProfileNative,ProfileFixtureState;
type PCard=^Cardinal;
TMockRiverList=class(TNativeRiverColourList)procedure Clear;override;end;
var Checks,I,J,K,Trial:Integer;Stream:TMemoryStream;RiverList:TMockRiverList;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('profile source check '+IntToStr(Checks));end;
procedure Near(A,B:Double);begin Check(Abs(A-B)<0.00001);end;
procedure TMockRiverList.Clear;begin Check(Pointer(Self)=ExpectedRiver);Inc(Clears);end;
'''
    for row in layouts:
        cls=row['class_name'];extent=row['extent'];fields=row['fields'];s+=f'procedure Test{cls};\nvar V:{cls};Raw:array[-16..{extent+15}]of Byte;Before:array[0..{extent-1}]of Byte;\nbegin\n'
        s+=f' FillChar(Raw,SizeOf(Raw),$A5);V:={cls}(@Raw[0]);PCard(@Raw[0])^:=$51525354;\n'
        for f in fields:
            name=f['name'];typ=f['type'];off=f['offset']
            if typ=='AnsiString':s+=f" FillChar(Raw[{off}],4,0);V.{name}:='seed:{name}';\n"
            else:
                val=dict(Integer='31+Trial',Single='1.25+Trial',Boolean='True',Double='31+Trial',Cardinal='$332211',TNativeRiverColourList='RiverList')[typ];s+=f' V.{name}:={val};\n'
        s+=f' Move(Raw[0],Before,SizeOf(Before));Check(Cardinal(V)-Cardinal(@Raw[0])=0);\n'
        for f in fields:s+=f" Check(Cardinal(@V.{f['name']})-Cardinal(V)={f['offset']});\n"
        method='LoadFromStream'if row['unit']in ['UIProfiles','MapGenerationProfiles']else'LoadFromValues'
        if row['unit']=='UIProfiles':s+=' ExpectedUI:=V;OldState:=\'old-state\';LastState:=\'untouched\';\n'
        if row['unit']=='WaterUniformNames':
            s+=' V.LoadFromValues(WaterNameNative.TOpaqueValueMap($11223344));\n'
        else:
            if cls=='TTerrainLocalParameterView':s+=' Check(not V.LoadFromValues(nil));\n'
            else:s+=f' V.{method}(nil);\n'
            s+=' for I:=0 to High(Before)do Check(Raw[I]=Before[I]);\n'
            s+=' Creates:=0;Frees:=0;Loads:=0;Items:=0;Counts:=0;Clears:=0;RiverLoads:=0;\n'
            if method=='LoadFromStream':s+=f' V.{method}(Stream);Check(Creates=1);Check(Frees=1);Check(Loads=1);\n'
            elif cls=='TTerrainLocalParameterView':s+=' Check(V.LoadFromValues(ProfileNative.TOpaqueValueMap($11223344)));\n'
            else:s+=f' V.{method}(ProfileNative.TOpaqueValueMap($11223344));\n'
        skip='(Mode=3)or(Mode=4)'if row['unit']=='UIProfiles'else'Mode=3'if row['unit']=='MapGenerationProfiles'else'False'
        s+=f' if {skip} then begin for I:=0 to High(Before)do Check(Raw[I]=Before[I]);end else begin\n'
        if row['unit']=='UIProfiles':s+=" Check(LastState=TextValue('StateMachineFileName',OldState));Check(Counts=0);Check(Items=Ord(Mode<>4));\n"
        if row['unit']=='MapGenerationProfiles':s+=" Check(Clears=1);Check(RiverLoads=Ord(Mode<>2));Check(Counts=1);Check(Items=1);\n"
        for f in fields:
            name=f['name'];typ=f['type']
            if typ=='TNativeRiverColourList':expected='RiverList'
            elif row['unit']=='WaterUniformNames':expected=f"TextValue('{name}','seed:{name}')"if typ=='AnsiString'else'Cardinal($15555555)'if name=='WaterStates'else''
            else:
                match=next((re.search(r'\b'+re.escape(name)+r":=Read(\w+)\(Values,'([^']*)',(.+)\);",op)for op in ops[cls]if re.search(r'\b'+re.escape(name)+r':=Read',op)),None)
                if match:
                    kind,key,default=match.groups();seed=dict(AnsiString="'seed:"+name+"'",Integer='31+Trial',Single='1.25+Trial',Boolean='True',Double='31+Trial',Cardinal='$332211')[typ]
                    if default==name:default=seed
                    expected=f"{kind.replace('Text','Text').replace('Single','Single').replace('Integer','Integer').replace('Boolean','Boolean')}Value('{key}',{default})"
                elif typ=='Cardinal':
                    expected=f"IntegerValue('{name}.Red',0)+IntegerValue('{name}.Green',0)*256+IntegerValue('{name}.Blue',0)*65536"
                elif name=='ProgressPosition':expected='0'
                else:raise AssertionError((cls,name))
            if row['unit']=='WaterUniformNames'and name=='WaterStates':s+=f' if Mode=1 then Check(V.{name}={expected})else Check(V.{name}=$332211);\n'
            elif typ in ['Single','Double']:s+=f' Near(V.{name},{expected});\n'
            else:s+=f' Check(V.{name}={expected});\n'
        s+=' end;\nCheck(PCard(@Raw[0])^=$51525354);\n'
        known={i for f in fields for i in range(f['offset'],f['offset']+f['width'])}|set(range(4))
        for i in range(4,extent):
            if i not in known:s+=f' Check(Raw[{i}]=$A5);\n'
        s+=f' for I:=-16 to -1 do Check(Raw[I]=$A5);for I:={extent} to {extent+15}do Check(Raw[I]=$A5);\n'
        for f in fields:
            if f['type']=='AnsiString':s+=f" V.{f['name']}:='';\n"
        s+='end;\n'
    s+='begin Stream:=TMemoryStream.Create;RiverList:=TMockRiverList.Create;ExpectedRiver:=RiverList;\n for Trial:=0 to 15 do for K:=0 to 4 do begin Mode:=K;\n'
    s+='\n'.join(' Test'+q['class_name']+';'for q in layouts)
    s+='\n end;RiverList.Free;Stream.Free;LastState:=\'\';OldState:=\'\';\n WriteLn(\'{"checks":\',Checks,\',"source_methods":11,"fixture_models":true}\');\nend.\n'
    return s.replace('WaterUniformNames,ProfileNative,','WaterUniformNames,WaterNameNative,ProfileNative,')


def run(out,cfg,compiler):
    directory=out/'pascal-scene-profiles'
    for name,value in models(directory).items():(directory/name).write_bytes(value.encode())
    (directory/'SceneProfileChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='SceneProfileChecks.dpr',output_image='SceneProfileChecks.exe');compiler(out,settings)
    value=subprocess.run([str(directory/'build/SceneProfileChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=30)
    assert value.returncode==0,(value.stdout,value.stderr)
    return dict(**json.loads(value.stdout),scope='Eleven actual source methods in owned borrowed buffers; complete field offsets/extents and opaque/outer guards, nil/default/override/empty-document/parse-failure profiles, scalar/Double/RGB/string semantics, normal-path document lifetime, river-list virtual callback and thirty flag names. Explicit parser/converter/state/list models. No native VFS, script execution, exception unwinding, game/renderer or native owning objects.')
