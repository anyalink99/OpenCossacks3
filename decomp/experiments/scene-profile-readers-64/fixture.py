"""Owned Win32 source-buffer tests, with explicit retained-service models."""
import copy,json,re,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent
read=lambda n:json.loads((EXP/n).read_bytes())
STATE='''unit ReaderFixtureState;
interface
var Mode,Mask,Reads,Setters,Children,Clamps:Integer;
 Trace:AnsiString;
procedure Seen(const Key:AnsiString);
function TextValue(const Key,Default:AnsiString):AnsiString;
function SingleValue(const Key:AnsiString;Default:Single):Single;
function IntegerValue(const Key:AnsiString;Default:Integer):Integer;
function BooleanValue(const Key:AnsiString;Default:Boolean):Boolean;
implementation
procedure Seen(const Key:AnsiString);begin Inc(Reads);Trace:=Trace+Key+';';end;
function TextValue(const Key,Default:AnsiString):AnsiString;
begin if Mode=1 then Result:=AnsiChar(Mask+1)+Key else Result:=Default;end;
function SingleValue(const Key:AnsiString;Default:Single):Single;
begin if Mode=1 then Result:=Length(Key)+Mask*0.125 else Result:=Default;end;
function IntegerValue(const Key:AnsiString;Default:Integer):Integer;
begin if Mode=1 then Result:=Length(Key)*17-Mask else Result:=Default;end;
function BooleanValue(const Key:AnsiString;Default:Boolean):Boolean;
begin if Mode=1 then Result:=Odd(Length(Key)+Mask)else Result:=Default;end;
end.
'''

def models(directory):
    source=(directory/'ReaderNative64.pas').read_text();source=source[:source.index('implementation')]
    source+='''implementation
uses SysUtils,ReaderFixtureState;
procedure OwnerCheck(Owner:TOpaqueValueMap);
begin if(Cardinal(Owner)<$100)or(Cardinal(Owner)>$103)then raise Exception.Create('owner ABI');end;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
begin OwnerCheck(Owner);Seen(Key);Result:=TextValue(Key,Default);end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
begin OwnerCheck(Owner);Seen(Key);Result:=SingleValue(Key,Default);end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
begin OwnerCheck(Owner);Seen(Key);Result:=IntegerValue(Key,Default);end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
begin OwnerCheck(Owner);Seen(Key);Result:=BooleanValue(Key,Default);end;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;
var Bit:Integer;
begin if Cardinal(Owner)<>$100 then raise Exception.Create('parent ABI');Inc(Children);
 if Key='RestrictInfo'then Bit:=0 else if Key='ElasticInfo'then Bit:=1 else if Key='FreeRotationInfo'then Bit:=2 else raise Exception.Create('child key');
 if Mask and(1 shl Bit)<>0 then Result:=TOpaqueValueMap($101+Bit)else Result:=nil;end;
function ClampSingle(Value,Minimum,Maximum:Single):Single;
begin Inc(Clamps);Result:=Value;if Result<Minimum then Result:=Minimum;if Result>Maximum then Result:=Maximum;end;
function ReadFloat3(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat3;Count:Integer):TFloat3;
begin OwnerCheck(Owner);if Count<>3 then raise Exception.Create('float3 ABI');Seen(Key);Result:=Default;
 if Mode=1 then begin Result.X:=Mask+1;Result.Y:=Mask+2;Result.Z:=Mask+3;end;end;
function ReadVector4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat4;Count:Integer):TFloat4;
begin OwnerCheck(Owner);if Count<>4 then raise Exception.Create('float4 ABI');Seen(Key);Result:=Default;
 if Mode=1 then begin Result.X:=Mask+1;Result.Y:=Mask+2;Result.Z:=Mask+3;Result.W:=Mask+4;end;end;
end.
'''
    result={'ReaderNative64.pas':source,'ReaderFixtureState.pas':STATE}
    for unit in ['CameraConfiguration64','MovementAnimation64','CompactProfiles64']:
        text=(directory/(unit+'.pas')).read_text()
        def replace(m):
            header=m[1];method=re.search(r'procedure (\w+)\.(\w+)',header)[2]
            if unit=='MovementAnimation64':
                field=method[3:];body=f"if Value<>TextValue('{field}','seed:{field}')then raise Exception.Create('string setter argument');{field}:=Value;"
            elif method=='SetFocalLength':body="if Abs(Value-SingleValue('MinFocalLength',30))>0.00001 then raise Exception.Create('focal clamp forwarding');FocalLength:=Value;"
            elif unit=='CameraConfiguration64':
                key=method[3:];default='False'if key=='FreeRotationMode'else'True'
                body=f"if Value<>BooleanValue('{key}',{default})then raise Exception.Create('camera setter argument');"
            else:
                key=method[3:];body=f"if Abs(Value-SingleValue('{key}',0))>0.00001 then raise Exception.Create('distance setter argument');"
            return header+"begin Inc(Setters);"+body+'end;'
        text=re.sub(r'(procedure \w+\.\w+\([^\n]*?\);)begin raise Exception\.Create\([^\n]*?\);end;',replace,text)
        text=text.replace('uses SysUtils;','uses SysUtils,ReaderFixtureState;')
        result[unit+'.pas']=text
    return result

def program():
    layouts=read('layouts.json');units=read('units.json')
    s='''program ReaderChecks;
{$APPTYPE CONSOLE}
uses Windows,SysUtils,ReaderNative64,ReaderFixtureState,'''+','.join(units)+''';
type PCard=^Cardinal;
 TNamedMock=class(TNamedSpatialProfileView)
 procedure Reserved00;override;procedure Reserved04;override;procedure Reserved08;override;
 procedure SetNativeName(const Value:AnsiString);override;
 end;
var Checks,I,K,Trial:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('reader check '+IntToStr(Checks));end;
procedure Near(A,B:Double);begin Check(Abs(A-B)<0.00001);end;
procedure TNamedMock.Reserved00;begin raise Exception.Create('wrong VMT slot0');end;
procedure TNamedMock.Reserved04;begin raise Exception.Create('wrong VMT slot4');end;
procedure TNamedMock.Reserved08;begin raise Exception.Create('wrong VMT slot8');end;
procedure TNamedMock.SetNativeName(const Value:AnsiString);begin Inc(Setters);Check(Value=TextValue('Name','seed:Name'));Name:=Value;end;
'''
    for row in layouts:
        cls=row['class_name'];extent=row['extent'];fields=row['fields'];flat=[]
        for f in fields:
            if row['unit']=='CameraConfiguration64' and f['name'] in {q['name']for q in row['height_angles']}:
                flat.append(dict(f,name='HeightAngles.'+f['name']))
            else:flat.append(f)
        s+=f'procedure Test{cls};\nvar V:{cls};Raw:array[-16..{extent+15}]of Byte;Before:array[0..{extent-1}]of Byte;ExpectedTrace:AnsiString;\nbegin\n'
        s+=f' FillChar(Raw,SizeOf(Raw),$A5);V:={cls}(@Raw[0]);PCard(@Raw[0])^:=$51525354;\n'
        if cls=='TNamedSpatialProfileView':s+=' PCard(@Raw[0])^:=Cardinal(TNamedMock);\n'
        for f in flat:
            name,typ,off=f['name'],f['type'],f['offset']
            if typ=='AnsiString':s+=f" FillChar(Raw[{off}],4,0);V.{name}:='seed:{name}';\n"
            elif typ in ['TFloat3','TFloat4']:
                for i,part in enumerate('XYZW'[:3 if typ=='TFloat3'else 4]):s+=f' V.{name}.{part}:={i+1}+Trial;\n'
            else:s+=f" V.{name}:={dict(Single='1.25+Trial',Integer='31+Trial',Boolean='True')[typ]};\n"
            s+=f' Check(Cardinal(@V.{name})-Cardinal(V)={off});\n'
        returns_boolean=cls in ['TNamedSpatialProfileView','TParticleTraceProfileView','TJointLimitProfileView','TNamedExtentProfileView']
        s+=' Move(Raw[0],Before,SizeOf(Before));Reads:=0;Setters:=0;Children:=0;Clamps:=0;Trace:=\'\';'
        s+='Check(not V.LoadFromValues(nil));\n'if returns_boolean else'V.LoadFromValues(nil);\n'
        s+=' Check(Reads=0);Check(Setters=0);Check(Children=0);Check(Clamps=0);for I:=0 to High(Before)do Check(Raw[I]=Before[I]);\n'
        s+=' Check(V.LoadFromValues(TOpaqueValueMap($100)));\n'if returns_boolean else' V.LoadFromValues(TOpaqueValueMap($100));\n'
        schema=read('schemas.json');ops=[]
        if row['unit']=='SeasonalTextures64':ops=schema['reader64-pilot']['operations']
        elif row['unit']=='CameraConfiguration64':ops=[q['source']for q in schema['camera64-probe']['operations']]
        elif row['unit']=='NamedSpatialProfiles64':ops=schema['named64-probe']['operations']
        elif row['unit']=='MovementAnimation64':ops=schema['animation64-probe']['operations']
        else:ops=row['operations']
        s+=" ExpectedTrace:='';\n"
        for opindex,op in enumerate(ops):
            key=re.search(r"Read\w+\((?:Values|Section),'([^']*)'",op)[1]
            conditional='True'
            if row['unit']=='CameraConfiguration64':
                if opindex<6:conditional='Mask and 1<>0'
                elif opindex<20:conditional='Mask and 2<>0'
                elif opindex<28:conditional='Mask and 4<>0'
            s+=f" if {conditional} then ExpectedTrace:=ExpectedTrace+'{key};';\n"
        s+=' Check(Trace=ExpectedTrace);\n'
        for f in flat:
            name,typ=f['name'],f['type'];short=name.split('.')[-1]
            setter='NativeName'if short=='Name'and cls=='TNamedSpatialProfileView'else short
            op=next((q for q in ops if re.search(r"(?:\b"+re.escape(short)+r":=|Set"+re.escape(setter)+r"\()Read",q)),None)
            if op is None:
                if short=='FocalLength':continue
                raise AssertionError((cls,name))
            match=re.search(r"Read(\w+)\((?:Values|Section),'([^']*)',(.+)\)",op);kind,key,default=match.groups();default=default.removesuffix(')')if op.strip().startswith('Set')else default
            conditional='True'
            if row['unit']=='CameraConfiguration64':
                at=next(i for i,q in enumerate(schema['camera64-probe']['operations'])if q['source']==op)
                if at<6:conditional='Mask and 1<>0'
                elif at<20:conditional='Mask and 2<>0'
                elif at<28:conditional='Mask and 4<>0'
            if typ in ['TFloat3','TFloat4']:
                for i,part in enumerate('XYZW'[:3 if typ=='TFloat3'else 4]):
                    seed=(f'{i+1}+Trial'if default.startswith(short+',')else default.split(',')[0]+'.'+part)
                    s+=f' if Mode=1 then Near(V.{name}.{part},Mask+{i+1})else Near(V.{name}.{part},{seed});\n'
            else:
                seed={'AnsiString':"'seed:"+short+"'",'Single':'1.25+Trial','Integer':'31+Trial','Boolean':'True'}[typ]
                if default==short:default=seed
                # Delphi accepts the original unsigned decimal defaults as signed integers.
                if typ=='Integer'and default=='4294967295':default='-1'
                if typ=='Integer'and default=='4294967294':default='-2'
                value=f"{kind}Value('{key}',{default})"
                check=lambda val:f'Near(V.{name},{val});'if typ=='Single'else f'Check(V.{name}={val});'
                s+=f' if {conditional} then '+check(value).rstrip(';')+' else '+check(seed)+'\n'
        if row['unit']=='CameraConfiguration64':
            s+=' Check(Children=3);Check(Setters=4);Check(Clamps=1);if Mode=1 then Near(V.FocalLength,SingleValue(\'MinFocalLength\',30))else Near(V.FocalLength,30);\n'
        elif cls=='TNamedSpatialProfileView':s+=' Check(Setters=1);\n'
        elif row['unit']=='MovementAnimation64':s+=' Check(Setters=7);\n'
        elif cls=='TShaderDistanceProfileView':s+=' Check(Setters=4);\n'
        known={i for f in flat for i in range(f['offset'],f['offset']+f['width'])}|set(range(4))
        for i in range(4,extent):
            if i not in known:s+=f' Check(Raw[{i}]=$A5);\n'
        s+=f' for I:=-16 to -1 do Check(Raw[I]=$A5);for I:={extent} to {extent+15}do Check(Raw[I]=$A5);\n'
        for f in flat:
            if f['type']=='AnsiString':s+=f" V.{f['name']}:='';\n"
        s+='end;\n'
    s+='begin for Trial:=0 to 15 do for K:=0 to 15 do begin Mode:=K div 8;Mask:=K mod 8;\n'
    for part in 'XYZ':s+=f' NativeExtentDefaultPosition.{part}:=Trial+Ord(\'{part}\');\n'
    for part in 'XYZW':s+=f' NativeTraceDefaultColour.{part}:=Trial+Ord(\'{part}\');\n'
    s+='\n'.join(' Test'+q['class_name']+';'for q in layouts)
    s+='\n end;Trace:=\'\';WriteLn(\'{"checks":\',Checks,\',"source_methods":8,"fixture_models":true}\');end.\n'
    return s

def run(out,cfg,compiler):
    directory=out/'pascal-scene-profile-readers'
    for name,value in models(directory).items():(directory/name).write_bytes(value.encode())
    (directory/'ReaderChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='ReaderChecks.dpr',output_image='ReaderChecks.exe');compiler(out,settings)
    value=subprocess.run([str(directory/'build/ReaderChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=30)
    assert value.returncode==0,(value.stdout,value.stderr)
    return dict(**json.loads(value.stdout),scope='Eight actual Pascal readers in owned buffers: field offsets, unknown padding, outer guards, nil/default/override values, all eight camera child masks, strings, vector widths and live default globals, virtual name dispatch and retained setter models. Native parser/setter internals, native owning lifetimes and native exception unwinding are excluded.')
