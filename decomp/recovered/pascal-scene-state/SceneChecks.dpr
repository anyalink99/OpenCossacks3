program SceneChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3SceneResources,C3MachineState,C3PlayerPayload,C3CompositeState,C3EnvironmentState,C3StateWire;
type
 TCompositeFixture=class(TCompositeView)
  procedure SetVisible(Value:Boolean);override;
 end;
 TSecondaryFixture=class(TSecondaryView)
  procedure SetVisible(Value:Boolean);override;
 end;
procedure TCompositeFixture.SetVisible(Value:Boolean);begin RequireFixture;Visible:=Value;end;
procedure TSecondaryFixture.SetVisible(Value:Boolean);begin RequireFixture;Visible:=Value;end;
var Checks:Integer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Fixture '+IntToStr(Checks));end;
procedure CheckWord(Stream:TStream;Expected:Cardinal);
var Value:Cardinal;
begin Stream.ReadBuffer(Value,4);Check(Value=Expected);end;
procedure CheckFloat(Stream:TStream;Expected:Single);
var Value:Single;
begin Stream.ReadBuffer(Value,4);Check(Value=Expected);end;
procedure CheckByte(Stream:TStream;Expected:Byte);
var Value:Byte;
begin Stream.ReadBuffer(Value,1);Check(Value=Expected);end;
var E:TCompositeEnvironment;C:TCompositeFixture;S:TSecondaryFixture;
 G:array[0..4]of TGradientView;M:TMemoryStream;I,J,K,Version,N:Integer;
 V:TValues;State:TState;Machine:TMachine;List:TStateList;R:TSceneResources;
 Flag:Boolean;A:Cardinal;F:Single;Colors:array[0..39]of Single;P:Pointer;
begin
 try
 StateFixtureModels:=True;EnvironmentFixtureModels:=True;
 E:=TCompositeEnvironment.Create;C:=TCompositeFixture.Create;S:=TSecondaryFixture.Create;E.Composite:=C;E.Secondary:=S;
 Check(Cardinal(@C.Visible)-Cardinal(C)=$64);Check(Cardinal(@C.F0A0)-Cardinal(C)=$A0);Check(Cardinal(@C.Flags)-Cardinal(C)=$C9);Check(Cardinal(@C.Enabled)-Cardinal(C)=$E0);Check(Cardinal(@C.Active)-Cardinal(C)=$FC);
 Check(Cardinal(@S.F0A0)-Cardinal(S)=$A0);Check(Cardinal(@S.F0B0)-Cardinal(S)=$B0);Check(Cardinal(@S.F188)-Cardinal(S)=$188);
 for I:=0 to 4 do begin G[I]:=TGradientView.Create;G[I].First:=TColorView.Create;G[I].Second:=TColorView.Create;
  for J:=0 to 3 do begin G[I].First.Vector[J]:=I*8+J+0.25;G[I].Second.Vector[J]:=I*8+J+4.25;end;
 end;
 C.F0E8:=G[0];C.F0EC:=G[1];C.F0F0:=G[2];C.F0F4:=G[3];C.F0F8:=G[4];
 C.F0A0:=$12345678;C.F0AC:=$87654321;C.F0B0:=1.25;C.F0B4:=17;C.F0B8:=-2.5;C.F0C0:=31;C.F0C4:=47;
 C.Mode:=3;C.Enabled:=True;C.Flags:=[cf0,cf2,cf4];C.Active:=True;C.Visible:=False;
 S.F0A4:=101;S.F0F0:=102;S.F0AC:=103;S.F0B0:=True;S.Visible:=True;
 S.F124:=999;S.F128:=1000;
 for I:=0 to 37 do begin F:=200+I+0.5;P:=Pointer(Cardinal(S)+$F4+Cardinal(I)*4);Move(F,P^,4);end;
 S.F0A0:=$AABBCCDD;CompositeEnabledFixture:=True;
 M:=TMemoryStream.Create;E.Save(M);Check(M.Size=360);M.Position:=0;
 CheckWord(M,$12345678);CheckWord(M,$87654321);CheckFloat(M,1.25);CheckWord(M,17);CheckFloat(M,-2.5);CheckWord(M,31);CheckWord(M,47);
 CheckByte(M,3);CheckByte(M,1);CheckByte(M,1);CheckByte(M,0);CheckByte(M,1);CheckByte(M,0);CheckByte(M,1);CheckByte(M,1);CheckByte(M,0);
 for I:=0 to 39 do CheckFloat(M,I+0.25);
 CheckWord(M,101);CheckWord(M,102);CheckWord(M,103);CheckByte(M,1);CheckByte(M,1);
 for I:=0 to 37 do if(I<>12)and(I<>13)then CheckFloat(M,200+I+0.5);
 CheckByte(M,1);CheckWord(M,$AABBCCDD);Check(M.Position=M.Size);
 // Load does not clear absent composite bits, and skips secondary offsets 124/128.
 C.Flags:=[cf1,cf3];C.F0A0:=0;C.F0B0:=0;C.Visible:=True;S.Visible:=False;CompositeEnabledFixture:=False;
 S.F124:=-71;S.F128:=-72;
 for I:=0 to 4 do for J:=0 to 3 do begin G[I].First.Vector[J]:=0;G[I].Second.Vector[J]:=0;end;
 M.Position:=0;E.Load(M);Check(M.Position=M.Size);Check(C.F0A0=$12345678);Check(C.F0B0=1.25);Check(C.Flags=[cf0,cf1,cf2,cf3,cf4]);Check(not C.Visible);Check(S.Visible);Check(S.F124=-71);Check(S.F128=-72);Check(CompositeEnabledFixture);Check(S.F0A0=$AABBCCDD);
 for I:=0 to 4 do for J:=0 to 3 do begin Check(G[I].First.Vector[J]=I*8+J+0.25);Check(G[I].Second.Vector[J]=I*8+J+4.25);end;
 E.Load(nil);E.Save(nil);Check(C.F0A0=$12345678);
 // Versioned resource reader keeps only three base paths; strings use explicit framing models.
 R:=TSceneResources.Create;
 for Version:=0 to 8 do begin
  M.Clear;WriteString(M,'ResourceBegin');WriteString(M,'Name');WriteString(M,'Root/');WriteString(M,'Data/');
  for I:=3 to 58 do WriteString(M,'discard');
  M.WriteBuffer(Version,4);
  if Version>=1 then WriteString(M,'v1');if Version>=2 then WriteString(M,'v2');
  if Version>=3 then for I:=0 to 6 do WriteString(M,'v3');
  if Version>=4 then for I:=0 to 1 do WriteString(M,'v4');
  if Version>=5 then for I:=0 to 1 do WriteString(M,'v5');
  if Version>=6 then WriteString(M,'v6');if Version>=7 then WriteString(M,'v7');
  if Version>=8 then begin for I:=0 to 4 do WriteString(M,'v8');Flag:=True;for I:=0 to 4 do M.WriteBuffer(Flag,1);end;
  WriteString(M,'ResourceEnd');R.F004:='nAmE';R.F00C:='rOoT/';R.F008:='dAtA/';M.Position:=0;R.Load(M);
  Check(M.Position=M.Size);Check(R.F004='nAmE');Check(R.F00C='rOoT/');Check(R.F008='dAtA/');
  M.Position:=0;R.F004:='other';R.Load(M);Check(M.Position=M.Size);Check(R.F004='Name');Check(R.F00C='Root/');Check(R.F008='Data/');
 end;
 M.Clear;WriteString(M,'wrong');M.Position:=0;R.Load(M);Check(R.F004='Name');Check(M.Position=M.Size);R.Load(nil);R.Save(nil);
 // Real managed record and parser code, with explicit native Add model.
 State:=TState.Create;for I:=0 to 63 do begin State.Flags12:=I;Check(State.HasCode=((I and $10)<>0));end;State.Free;
 V:=TValues.Create;Check(SizeOf(TValue)=12);Check(V.Count=0);Check(V.Serialize(-1)='');Check(V.Serialize(0)='');
 V.Parse('first=one=two');V.Parse('empty=');V.Parse('bare');V.Parse('=value');
 Check(V.Count=4);Check(V.Items[0].Name='first');Check(V.Items[0].Value='one=two');Check(V.Serialize(0)='first=one=two');Check(V.Serialize(1)='empty=');Check(V.Serialize(2)='bare=');Check(V.Serialize(3)='=value');Check(V.Serialize(4)='');
 V.Clear;Check(V.Count=0);Check(Length(V.Items)=0);
 Machine:=TMachine.Create;List:=TStateList.Create;Machine.States:=List;List.Count:=0;
 Check(Machine.CurrentName='');for I:=-3 to 2 do Check(Machine.StateAt(I)=nil);
 Check(StateModelCalls>0);
 Writeln('checks ',Checks,' models ',StateModelCalls);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
