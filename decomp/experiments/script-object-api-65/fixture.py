"""Actual source callbacks in owned borrowed buffers and explicit service models."""
import copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-script-object-api-65'
read=lambda n:json.loads((EXP/n).read_bytes())
STATE='''unit ObjectFixtureState;
interface
uses ScriptObjectNative65;
var ModelChecks,RuntimeCalls,HasCalls,CurrentCalls,ResolveCalls,ManagerCalls,KindCalls,FindCalls,LookupCalls,CoordinateCalls:Integer;
 HasContext,ResolvePresent,ManagerPresent,Hit,FXPresent,FXCorrect,SwitchCurrent:Boolean;
 KindCode:Byte;ExpectedHandle:Integer;ExpectedManager,ExpectedKey:AnsiString;
 Host:TScriptRuntimeView;World:TSceneWorldView;Libraries:TSceneLibrariesView;List:TPfxManagerListView;Manager:TPfxManagerView;
 ObjA,ObjB:TGameObjectView;FX:TSourcePFXEffectView;
 Coordinates:array[0..2]of TCoordinatesView;ExpectedCoordinates:array[0..2,0..2]of Single;
procedure Verify(Value:Boolean);
procedure ResetCalls;
function Lookup(Owner:Pointer;const Key:AnsiString;Kind:Integer):Pointer;
implementation
uses SysUtils;
procedure Verify(Value:Boolean);begin Inc(ModelChecks);if not Value then raise Exception.Create('Retained service model contract');end;
procedure ResetCalls;begin RuntimeCalls:=0;HasCalls:=0;CurrentCalls:=0;ResolveCalls:=0;ManagerCalls:=0;KindCalls:=0;FindCalls:=0;LookupCalls:=0;CoordinateCalls:=0;end;
function Lookup(Owner:Pointer;const Key:AnsiString;Kind:Integer):Pointer;
begin Verify(Owner=Pointer(ObjA));Verify(Key=ExpectedKey);Verify(Kind=KindCode);Inc(LookupCalls);if Hit then Result:=ObjA else Result:=nil;end;
end.
'''

def models(directory):
    text=(directory/'ScriptObjectNative65.pas').read_text();text=text[:text.index('implementation')]
    text+='''implementation
uses ObjectFixtureState;
function Runtime:TScriptRuntimeView;begin Inc(RuntimeCalls);Result:=Host;end;
function TScriptRuntimeView.HasCurrentObject:Boolean;begin Verify(Self=Host);Inc(HasCalls);Result:=HasContext;end;
function TScriptRuntimeView.CurrentObject:TGameObjectView;
begin Verify(Self=Host);Inc(CurrentCalls);if SwitchCurrent and(CurrentCalls=2)then Result:=ObjB else Result:=ObjA;end;
function TScriptRuntimeView.ObjectByHandle(Handle:Integer):TGameObjectView;
begin Verify(Self=Host);Verify(Handle=ExpectedHandle);Inc(ResolveCalls);if ResolvePresent then Result:=ObjA else Result:=nil;end;
function TPfxManagerView.Kind:Byte;begin Verify(Self=Manager);Inc(KindCalls);Result:=KindCode;end;
function TPfxManagerListView.Find(const Name:AnsiString):TPfxManagerView;
begin Verify(Self=List);Verify(Name=ExpectedManager);Inc(ManagerCalls);if ManagerPresent then Result:=Manager else Result:=nil;end;
function TPfxManagerListView.FindEffect(Owner:TGameObjectView;const Name,Key:AnsiString):TObject;
begin Verify(Self=List);Verify(Owner=ObjA);Verify(Name=ExpectedManager);Verify(Key=ExpectedKey);Inc(FindCalls);
 if not FXPresent then Result:=nil else if FXCorrect then Result:=FX else Result:=ObjB;end;
procedure TCoordinatesView.SetCoordinate(Index:Integer;Value:Single);
begin Verify((CoordinateCalls>=0)and(CoordinateCalls<3));Verify(Self=Coordinates[CoordinateCalls]);Verify(Index=2);
 Verify(Abs(DirectX-ExpectedCoordinates[CoordinateCalls,0])<0.00001);Verify(Abs(DirectY-ExpectedCoordinates[CoordinateCalls,1])<0.00001);
 Verify(Abs(Value-ExpectedCoordinates[CoordinateCalls,2])<0.00001);Inc(CoordinateCalls);DirectZ:=Value;end;
'''
    for i in range(1,10):text+=f'function TGameObjectView.FindEffectKind{i:02d}(const Key:AnsiString):Pointer;begin Result:=Lookup(Self,Key,{i});end;\n'
    return {'ScriptObjectNative65.pas':text+'end.\n','ObjectFixtureState.pas':STATE}

def program():
    s='''program ObjectSourceChecks;
{$APPTYPE CONSOLE}
uses Windows,SysUtils,ScriptObjectNative65,ScriptObjectEffects65,ScriptObjectState65,ObjectFixtureState;
type PCard=^Cardinal;
var A,B:array[-16..419]of Byte;R:array[-16..95]of Byte;W:array[-16..99]of Byte;L:array[-16..155]of Byte;
 M,Q:array[-16..19]of Byte;F:array[-16..55]of Byte;C:array[0..2,-16..55]of Byte;
 BeforeA,BeforeB:array[-16..419]of Byte;
 Checks,I,J,K,N,V,Trial,ExpectedA,ExpectedB,OldA,OldB:Integer;Enter,Got:Boolean;
 X,Y,Z,SX,SY,SZ,ExpectedScale:Single;
 ScaleCases:array[0..4,0..3]of Single=((1,1,1,6),(2,-1,0.5,3),(0,0,0,0),(-1,-2,-3,-12),(0.25,2,4,12.5));
 FloatBits:array[0..7]of Cardinal=($00000000,$80000000,$3F800000,$BF800000,$7F800000,$FF800000,$7FC01234,$00000001);
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Object source check '+IntToStr(Checks));end;
procedure Near(Left,Right:Single);begin Check(Abs(Left-Right)<0.00001);end;
procedure ResetObjects;
begin
 FillChar(A,SizeOf(A),$A5);FillChar(B,SizeOf(B),$A5);ObjA:=TGameObjectView(@A[0]);ObjB:=TGameObjectView(@B[0]);
 PCard(@A[0])^:=Cardinal(TGameObjectView);PCard(@B[0])^:=Cardinal(TGameObjectView);
 ObjA.Direction:=Coordinates[0];ObjB.Direction:=Coordinates[0];SwitchCurrent:=False;
end;
procedure CheckStateBytes;
begin
 for N:=Low(A)to High(A)do if N=$190 then begin Check(A[N]=ExpectedA);Check(B[N]=ExpectedB);end
 else begin Check(A[N]=BeforeA[N]);Check(B[N]=BeforeB[N]);end;
end;
procedure TestState;
begin
 for K:=0 to 7 do for I:=0 to 255 do begin
  HasContext:=K and 1<>0;ResolvePresent:=K and 2<>0;
'''
    for row in read('state-flags.json'):
        name=row['symbol'];mask=row['mask'];args=['ExpectedHandle']if row['byhandle']else[]
        if row['flag']:args.append('V<>0')
        call=name+('('+','.join(args)+')'if args else'')+';'
        s+=f' for V:=0 to {1 if row["flag"]else 0}do begin ResetObjects;SwitchCurrent:=K and 4<>0;ResetCalls;\n'
        s+=' A[$190]:=I;B[$190]:=255-I;OldA:=A[$190];OldB:=B[$190];ExpectedA:=OldA;ExpectedB:=OldB;Move(A,BeforeA,SizeOf(A));Move(B,BeforeB,SizeOf(B));\n'
        s+=' Enter:='+('ResolvePresent'if row['byhandle']else'HasContext')+';\n '+call+'\n'
        expected=f'(OldA or {mask})'if not row['flag']else f'((OldA or {mask})and 255)'
        s+=' if Enter then begin\n'
        if row['flag']:s+=f' if V<>0 then ExpectedA:={expected}else ExpectedA:=OldA and(255 xor {mask});\n'
        else:s+=f' ExpectedA:={expected};\n'
        if not row['byhandle']:s+=' if SwitchCurrent then begin ExpectedB:=ExpectedA;ExpectedA:=OldA;end;\n'
        s+=' end;CheckStateBytes;\n'
        s+=(' Check(ResolveCalls=1);Check(CurrentCalls=0);Check(HasCalls=0);\n'if row['byhandle']else' Check(HasCalls=1);Check(CurrentCalls=2*Ord(Enter));Check(ResolveCalls=0);\n')
        s+=' end;\n'
    s+=''' end;
end;
procedure TestDirection;
begin for K:=0 to 1 do for I:=0 to 7 do begin
 ResetObjects;ResolvePresent:=K<>0;ResetCalls;
 PCard(@Coordinates[0].DirectX)^:=FloatBits[I];PCard(@Coordinates[0].DirectY)^:=FloatBits[(I+1)mod 8];PCard(@Coordinates[0].DirectZ)^:=FloatBits[(I+2)mod 8];
 PCard(@X)^:=$3F400000;PCard(@Y)^:=$BF400000;PCard(@Z)^:=$3F000000;
 GetGameObjectDirectionByHandle(ExpectedHandle,X,Y,Z);Check(ResolveCalls=1);
 if ResolvePresent then begin Check(PCard(@X)^=FloatBits[I]);Check(PCard(@Y)^=FloatBits[(I+1)mod 8]);Check(PCard(@Z)^=FloatBits[(I+2)mod 8]);end
 else begin Check(PCard(@X)^=$3F400000);Check(PCard(@Y)^=$BF400000);Check(PCard(@Z)^=$3F000000);end;
end;end;
procedure ResetEffects;
begin
 ResetObjects;ResetCalls;FillChar(F,SizeOf(F),$A5);FX:=TSourcePFXEffectView(@F[0]);PCard(@F[0])^:=Cardinal(TSourcePFXEffectView);
 for J:=0 to 2 do begin FillChar(C[J],SizeOf(C[J]),$A5);Coordinates[J]:=TCoordinatesView(@C[J,0]);
 Coordinates[J].DirectX:=4+4*J;Coordinates[J].DirectY:=8+4*J;Coordinates[J].DirectZ:=12+4*J;
 ExpectedCoordinates[J,0]:=(4+4*J)*SX;ExpectedCoordinates[J,1]:=(8+4*J)*SY;ExpectedCoordinates[J,2]:=(12+4*J)*SZ;end;
 FX.Vector1C:=Coordinates[0];FX.Vector20:=Coordinates[1];FX.Vector18:=Coordinates[2];FX.Scale24:=6;
end;
procedure CheckEffects;
begin
 Check(CoordinateCalls=3*Ord(Enter));
 for J:=0 to 2 do begin
 if Enter then begin Near(Coordinates[J].DirectX,ExpectedCoordinates[J,0]);Near(Coordinates[J].DirectY,ExpectedCoordinates[J,1]);Near(Coordinates[J].DirectZ,ExpectedCoordinates[J,2]);end
 else begin Near(Coordinates[J].DirectX,4+4*J);Near(Coordinates[J].DirectY,8+4*J);Near(Coordinates[J].DirectZ,12+4*J);end;
 for N:=-16 to 55 do if(N<28)or(N>39)then Check(C[J,N]=$A5);
 end;
 if Enter then Near(FX.Scale24,ExpectedScale)else Near(FX.Scale24,6);
 for N:=-16 to 55 do if(N<0)or(N>3)and((N<24)or(N>39))then Check(F[N]=$A5);
 Check(FX.Vector1C=Coordinates[0]);Check(FX.Vector20=Coordinates[1]);Check(FX.Vector18=Coordinates[2]);
end;
procedure TestScales;
begin for Trial:=0 to 4 do for K:=0 to 15 do begin
 SX:=ScaleCases[Trial,0];SY:=ScaleCases[Trial,1];SZ:=ScaleCases[Trial,2];ExpectedScale:=ScaleCases[Trial,3];
 HasContext:=K and 1<>0;ResolvePresent:=K and 1<>0;FXPresent:=K and 2<>0;FXCorrect:=K and 4<>0;
 ExpectedManager:=Chr(K)+'manager';ExpectedKey:=Chr(255-K)+'key';ResetEffects;Enter:=ResolvePresent and FXPresent and FXCorrect;
 GameObjectPFXScaleByHandle(ExpectedHandle,ExpectedManager,ExpectedKey,SX,SY,SZ);
 Check(ResolveCalls=1);Check(FindCalls=Ord(ResolvePresent));CheckEffects;
 ResetEffects;Enter:=HasContext and FXPresent and FXCorrect;
 MyGameObjectPFXScale(ExpectedManager,ExpectedKey,SX,SY,SZ);
 Check(HasCalls=1);Check(CurrentCalls=Ord(HasContext));Check(FindCalls=Ord(HasContext));CheckEffects;
end;end;
procedure TestCreated;
begin for K:=0 to 7 do for I:=0 to 11 do begin
 ResetObjects;ResetCalls;HasContext:=K and 1<>0;ManagerPresent:=K and 2<>0;Hit:=K and 4<>0;KindCode:=I;if I=11 then KindCode:=255;
 ExpectedManager:=Chr(I)+'manager';ExpectedKey:=Chr(255-I)+'key';
 Got:=MyGameObjectPFXIsCreated(ExpectedManager,ExpectedKey);
 Check(Got=(HasContext and ManagerPresent and(KindCode>=1)and(KindCode<=9)and Hit));
 Check(ManagerCalls=Ord(HasContext));Check(CurrentCalls=Ord(HasContext and ManagerPresent and(KindCode>=1)and(KindCode<=9)));
 Check(LookupCalls=CurrentCalls);
end;end;
begin
 Check(SizeOf(TNativeByteFlags)=1);Check(TGameObjectView.InstanceSize=404);Check(TCoordinatesView.InstanceSize=40);Check(TSourcePFXEffectView.InstanceSize=40);
 Check(TScriptRuntimeView.InstanceSize=80);Check(TSceneWorldView.InstanceSize=84);Check(TSceneLibrariesView.InstanceSize=140);
 Host:=TScriptRuntimeView(@R[0]);World:=TSceneWorldView(@W[0]);Libraries:=TSceneLibrariesView(@L[0]);List:=TPfxManagerListView(@Q[0]);Manager:=TPfxManagerView(@M[0]);
 FillChar(R,SizeOf(R),$A5);FillChar(W,SizeOf(W),$A5);FillChar(L,SizeOf(L),$A5);FillChar(Q,SizeOf(Q),$A5);FillChar(M,SizeOf(M),$A5);
 Host.World:=World;World.Libraries:=Libraries;Libraries.PfxManagers:=List;
 Check(Cardinal(@Host.World)-Cardinal(Host)=76);Check(Cardinal(@World.Libraries)-Cardinal(World)=80);Check(Cardinal(@Libraries.PfxManagers)-Cardinal(Libraries)=136);
 for J:=0 to 2 do Coordinates[J]:=TCoordinatesView(@C[J,0]);
 ExpectedHandle:=-37;TestState;TestDirection;TestScales;TestCreated;
 ExpectedManager:='';ExpectedKey:='';WriteLn('{"checks":',Checks+ModelChecks,',"source_methods":11,"fixture_models":true}');
end.
'''
    return s

def run(out,cfg,compiler):
    directory=out/UNIT
    for name,value in models(directory).items():(directory/name).write_bytes(value.encode())
    (directory/'ObjectSourceChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='ObjectSourceChecks.dpr',output_image='ObjectSourceChecks.exe');compiler(out,settings)
    value=subprocess.run([str(directory/'build/ObjectSourceChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=45);assert value.returncode==0,(value.stdout,value.stderr)
    return dict(**json.loads(value.stdout),scope='Eleven actual callbacks in owned borrowed buffers. All 256 byte-set states, boolean/nil/changed-current-context cases and guards; exact vector bit copies including negative zero/NaN/infinity payloads; PFX nil/wrong/exact source-class models, three ordered coordinate setters and finite scale examples; nine-kind lookup dispatch. Native PFX creation/rendering, native owning lifetimes, native class hierarchy traversal and exceptional floating-point behavior are excluded.')
