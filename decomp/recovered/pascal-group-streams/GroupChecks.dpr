program GroupChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3GroupStreams,C3GroupGlobals,C3GroupServices,C3StateWire;
const ExpectedFormation=False;
type
 TTestMember=class(TMember) Caption:AnsiString;end;
 TTestMembers=class(TMemberList) Items:TList;end;
 TTestValues=class(TValueList) Items:TList;end;
 TTestValue=class(TValuesView) Number:Integer;end;
 TTestLookup=class(TObjectLookup) Objects:TList;Wrong:TObject;end;
 TTestOwner=class(TGroupOwner) Lookup:TTestLookup;Restores,LastKey:Integer;LastDelay:Single;LastGroup:TObject;end;
 TTestState=class(TGroupState) procedure Save(Stream:TStream);override;procedure Load(Stream:TStream);override;end;
 TTestGroup=class(TGroup) FixtureOwner:TTestOwner;end;
 TTestStream=class(TMemoryStream)
  Reads,Writes,ReadFailure,WriteFailure,VersionOffset,ReservedOffset:Integer;
  TracedGroup:TGroup;
  function Read(var Buffer;Count:Longint):Longint;override;
  function Write(const Buffer;Count:Longint):Longint;override;
 end;
var Checks,FormationReads,FormationWrites:Integer;Owner:TTestOwner;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('Check '+IntToStr(Checks));end;
procedure Marker(Stream:TStream;Value:Integer;Writing:Boolean);
var Got:Integer;
begin if Writing then Stream.WriteBuffer(Value,4)else begin Stream.ReadBuffer(Got,4);Check(Got=Value);end;end;
procedure TTestState.Save(Stream:TStream);begin Marker(Stream,$3333,True);end;
procedure TTestState.Load(Stream:TStream);begin Marker(Stream,$3333,False);end;
function TTestStream.Read(var Buffer;Count:Longint):Longint;
begin Inc(Reads);if Reads=ReadFailure then raise EReadError.Create('owned read failure');Result:=inherited Read(Buffer,Count);end;
function TTestStream.Write(const Buffer;Count:Longint):Longint;
begin
 Inc(Writes);if Writes=WriteFailure then raise EWriteError.Create('owned write failure');
 if(Count=4)and(PInteger(@Buffer)^=7)then VersionOffset:=Position;
 if(TracedGroup<>nil)and(@Buffer=@TracedGroup.Value030)then ReservedOffset:=Position+Count;
 Result:=inherited Write(Buffer,Count);
end;
procedure ClearValueList(List:TTestValues);
var I:Integer;
begin for I:=0 to List.Items.Count-1 do TObject(List.Items[I]).Free;List.Items.Clear;List.Count:=0;end;
function Service(Op:TGroupService;Instance,A,B,C:Pointer):Pointer;
var I,N:Integer;V:TTestValue;S:TStream;L:TList;Group:TTestGroup;R:TRecords;F:Single;
begin Result:=nil;case Op of
 gsMemberName:PAnsiString(A)^:=TTestMember(Instance).Caption;
 gsIndexOf:Result:=Pointer(TTestMembers(Instance).Items.IndexOf(A));
 gsFindID:begin
  if Integer(A)=777 then Result:=TTestLookup(Instance).Wrong else begin
   L:=TTestLookup(Instance).Objects;
   for I:=0 to L.Count-1 do if TMember(L[I]).Identifier=Integer(A)then begin Result:=L[I];Break;end;
  end;
 end;
 gsObjectLookup:Result:=TTestOwner(Instance).Lookup;
 gsFindName:begin L:=TTestOwner(Instance).Lookup.Objects;for I:=0 to L.Count-1 do if TTestMember(L[I]).Caption=PAnsiString(A)^then begin Result:=L[I];Break;end;end;
 gsRestoreGroup:begin Inc(TTestOwner(Instance).Restores);TTestOwner(Instance).LastGroup:=TObject(A);TTestOwner(Instance).LastKey:=Integer(B);TTestOwner(Instance).LastDelay:=PSingle(C)^;end;
 gsComponent:case Integer(A)of 0:TComponents(Instance).X:=PSingle(B)^;1:TComponents(Instance).Y:=PSingle(B)^;2:TComponents(Instance).Z:=PSingle(B)^;else raise Exception.Create('component index');end;
 gsSetRecordCount:begin
  N:=Integer(A);if(N<0)or(N>256)then raise Exception.Create('owned record count limit');
  R:=TRecords(Instance);ReallocMem(R.Data,N*16);R.Count:=N;if N>0 then FillChar(R.Data^,N*16,0);
 end;
 gsOwner:Result:=TTestGroup(Instance).FixtureOwner;
 gsClearMembers:TTestMembers(TGroup(Instance).Members).Items.Clear;
 gsCount:Result:=Pointer(TTestMembers(TGroup(Instance).Members).Items.Count);
 gsItem:begin L:=TTestMembers(TGroup(Instance).Members).Items;I:=Integer(A);if(I>=0)and(I<L.Count)then Result:=L[I];end;
 gsAttach:if A<>nil then TTestMembers(TGroup(Instance).Members).Items.Add(A);
 gsSetActive:TGroup(Instance).Active:=Integer(A)<>0;
 gsClearValues:ClearValueList(TTestValues(TGroup(Instance).Values));
 gsAddValue:begin Group:=TTestGroup(Instance);V:=TTestValue.Create;TTestValues(Group.Values).Items.Add(V);Inc(Group.Values.Count);Result:=V;end;
 gsValueAt:Result:=TTestValues(TGroup(Instance).Values).Items[Integer(A)];
 gsMovementLoad:Marker(TStream(A),$2222,False);
 gsMovementSave:Marker(TStream(A),$2222,True);
 gsGroupMachineLoad:Marker(TStream(A),$1111,False);
 gsGroupMachineSave:Marker(TStream(A),$1111,True);
 gsBinaryFormationLoad:Marker(TStream(A),$5555,False);
 gsBinaryFormationSave:Marker(TStream(A),$5555,True);
 gsFormationLoad:begin Inc(FormationReads);Marker(TStream(A),$4444,False);end;
 gsFormationSave:begin Inc(FormationWrites);Marker(TStream(A),$4444,True);end;
 gsValuesLoad:begin S:=TStream(A);S.ReadBuffer(TTestValue(Instance).Number,4);end;
 gsValuesSave:begin S:=TStream(A);S.WriteBuffer(TTestValue(Instance).Number,4);end;
 else raise Exception.Create('unexpected group fixture operation');end;
end;
function NewGroup:TTestGroup;
begin
 Result:=TTestGroup.Create(nil);Result.FixtureOwner:=Owner;
 Result.Members:=TTestMembers.Create;TTestMembers(Result.Members).Items:=TList.Create;
 Result.Values:=TTestValues.Create;TTestValues(Result.Values).Items:=TList.Create;
 Result.Records:=TRecords.Create;Result.Machine:=TGroupMachine.Create;
 Result.Movement:=TMovement.Create;Result.Color:=TComponents.Create;Result.State:=TTestState.Create;
 Result.Formation:=TFormation.Create;Result.Formation.Items:=TBinaryFormation.Create;
end;
procedure FreeGroup(G:TTestGroup);
begin
 ClearValueList(TTestValues(G.Values));TTestValues(G.Values).Items.Free;G.Values.Free;
 TTestMembers(G.Members).Items.Free;G.Members.Free;FreeMem(G.Records.Data);G.Records.Free;
 G.Machine.Free;G.Movement.Free;G.Color.Free;G.State.Free;G.Formation.Items.Free;G.Formation.Free;G.Free;
end;
procedure FillGroup(G:TTestGroup);
var I,J:Integer;
begin
 G.Name:='group';G.ScriptName:='script';G.LabelText:='label';G.Value01C:=101;G.Value020:=202;G.Time28:=12.5;
 G.Position.X:=1;G.Position.Y:=2;G.Position.Z:=3;G.Direction.X:=4;G.Direction.Y:=5;G.Direction.Z:=6;
 G.PositionE8.X:=7;G.PositionE8.Y:=8;G.PositionE8.Z:=9;G.DirectionF8.X:=10;G.DirectionF8.Y:=11;G.DirectionF8.Z:=12;
 G.Value0A1:=True;G.Value0A2:=False;G.Value1AC:=True;G.Value19C:=66;G.Value1A0:=True;G.Value170:=17;G.Value174:=123;G.Value178:=18;
 G.SavedDelay:=2.5;G.SavedKey:=42;G.LastTime:=98.25;G.Active:=True;G.Movement.Enabled:=True;
 G.Color.X:=1.5;G.Color.Y:=2.5;G.Color.Z:=3.5;
 G.Attach(TMember(Owner.Lookup.Objects[0]));G.Attach(TMember(Owner.Lookup.Objects[1]));
 G.Target:=G.Item(0);G.Target188:=nil;G.Target18C:=G.Item(1);
 G.Records.SetCount(2);for I:=0 to 1 do for J:=0 to 15 do G.Records.Data^[I].Bytes[J]:=I*16+J;
 TTestValue(G.AddValue).Number:=1001;TTestValue(G.AddValue).Number:=1002;
end;
procedure Layout;
var G:TTestGroup;M:TMember;
begin G:=NewGroup;M:=TMember.Create;try
 Check(TGroup.InstanceSize=432);Check(Integer(@G.Name)-Integer(G)=$0c);Check(Integer(@G.Machine)-Integer(G)=$18);
 Check(Integer(@G.Time28)-Integer(G)=$28);Check(Integer(@G.Position)-Integer(G)=$48);Check(Integer(@G.ScriptName)-Integer(G)=$e0);
 Check(Integer(@G.LastTime)-Integer(G)=$14c);Check(Integer(@G.LabelText)-Integer(G)=$158);Check(Integer(@G.Records)-Integer(G)=$17c);
 Check(Integer(@G.Values)-Integer(G)=$180);Check(Integer(@G.Active)-Integer(G)=$194);Check(Integer(@G.Value1AC)-Integer(G)=$1ac);
 Check(SizeOf(G.Time28)=8);Check(SizeOf(G.Value1AC)=1);Check(SizeOf(TGroupRecord)=16);
 Check(Integer(@M.Identifier)-Integer(M)=$174);
 Check(Integer(@G.Records.Count)-Integer(G.Records)=8);Check(Integer(@G.Records.Data)-Integer(G.Records)=$24);
 finally M.Free;FreeGroup(G);end;end;
procedure CheckBase(A,B:TTestGroup);
begin
 Check(A.Name=B.Name);Check(A.ScriptName=B.ScriptName);Check(A.LabelText=B.LabelText);
 Check(A.Value01C=B.Value01C);Check(A.Value020=B.Value020);Check(A.Time28=B.Time28);
 Check(CompareMem(@A.Position,@B.Position,12));Check(CompareMem(@A.Direction,@B.Direction,12));
 Check(A.LastTime=B.LastTime);Check(B.Machine.Owner=B);Check(B.Count=2);Check(B.Item(0)=Owner.Lookup.Objects[0]);Check(B.Item(1)=Owner.Lookup.Objects[1]);
 Check(A.Color.X=B.Color.X);Check(A.Color.Y=B.Color.Y);Check(A.Color.Z=B.Color.Z);Check(B.Value15C);
end;
procedure CurrentRoundTrips;
var A,B:TTestGroup;S:TTestStream;Mode,I,Calls:Integer;
begin for Mode:=0 to 1 do begin A:=NewGroup;B:=NewGroup;S:=TTestStream.Create;try
 FillGroup(A);FormationReads:=0;FormationWrites:=0;S.TracedGroup:=A;S.VersionOffset:=-1;S.ReservedOffset:=-1;A.Save(S,Mode);Check(S.VersionOffset>0);Check(S.ReservedOffset>0);
 Check(PInteger(Pointer(Integer(S.Memory)+S.VersionOffset))^=7);
 Check(FormationWrites=Ord(ExpectedFormation));
 Check(PChar(S.Memory)[4]='g');S.Position:=0;Owner.Restores:=0;B.Load(S,Mode);Check(S.Position=S.Size);CheckBase(A,B);Check(FormationReads=Ord(ExpectedFormation));
 Check(B.Active=A.Active);Check(B.Target=A.Target);Check(B.Target188=nil);Check(B.Target18C=A.Target18C);
 Check(B.Records.Count=2);Check(CompareMem(A.Records.Data,B.Records.Data,32));Check(B.Values.Count=2);
 for I:=0 to 1 do Check(TTestValue(B.ValueAt(I)).Number=1001+I);
 Check(Owner.Restores=1);Check(Owner.LastGroup=B);Check(Owner.LastKey=42);Check(Owner.LastDelay=2.5);
 Check(B.Movement.Enabled);Check(B.Value1A0);Check(B.Value1AC);Check(B.Value19C=66);
 Calls:=GroupCalls;B.Save(nil,Mode);B.Load(nil,Mode);Check(GroupCalls=Calls);
 finally S.Free;FreeGroup(B);FreeGroup(A);end;end;end;
procedure Versions;
var A,B:TTestGroup;Full:TTestStream;S:TMemoryStream;Version,N,I:Integer;Zeros:array[0..55]of Byte;
begin A:=NewGroup;Full:=TTestStream.Create;try FillGroup(A);A.Save(Full,1);Check(Full.VersionOffset>0);FillChar(Zeros,56,0);
 for Version:=0 to 7 do begin B:=NewGroup;S:=TMemoryStream.Create;try
  case Version of
  0:N:=Full.VersionOffset+4;
  1:N:=Full.VersionOffset+4+54;
  2:N:=Full.Size-17;3:N:=Full.Size-15;4:N:=Full.Size-7;5:N:=Full.Size-6;6:N:=Full.Size-1;
  else N:=Full.Size;end;
  S.WriteBuffer(Full.Memory^,N);if Version=1 then S.WriteBuffer(Zeros,56);
  S.Position:=Full.VersionOffset;S.WriteBuffer(Version,4);S.Position:=0;Owner.Restores:=0;B.Load(S,1);
  Check(S.Position=S.Size);CheckBase(A,B);
  if Version>=1 then begin Check(CompareMem(@A.PositionE8,@B.PositionE8,12));Check(CompareMem(@A.DirectionF8,@B.DirectionF8,12));Check(B.Active);end;
  if Version=1 then begin Check(B.Value0A8=1);Check(B.Value0B4=1);end;
  if Version>=2 then begin Check(B.Records.Count=2);Check(B.Values.Count=2);Check(B.Target=A.Target);Check(B.Target188=nil);Check(B.Target18C=A.Target18C);end;
  if Version>=3 then Check(B.Value0A1);
  Check((Owner.Restores=1)=(Version>=4));Check(B.Movement.Enabled=(Version>=5));Check(B.Value1A0=(Version>=6));Check(B.Value1AC=(Version>=7));
 finally S.Free;FreeGroup(B);end;end;
 finally Full.Free;FreeGroup(A);end;end;
procedure MissingAndFailures;
var A,B:TTestGroup;S:TTestStream;ID,CaseID:Integer;Raised:Boolean;
begin A:=NewGroup;S:=TTestStream.Create;try FillGroup(A);A.Save(S,1);
 for CaseID:=0 to 1 do begin B:=NewGroup;try
  if CaseID=0 then ID:=777 else ID:=999;S.Position:=4+Length(A.Name)+4+4;S.WriteBuffer(ID,4);S.Position:=0;B.Load(S,1);Check(B.Count=1);Check(B.Item(0)=Owner.Lookup.Objects[0]);Check(B.Target18C=nil);
 finally FreeGroup(B);end;end;
 S.Clear;S.Writes:=0;S.WriteFailure:=10;Raised:=False;try A.Save(S,0);except on E:EWriteError do Raised:=True;end;Check(Raised);Check(S.Size>0);Check(A.Name='group');
 S.WriteFailure:=0;S.Clear;A.Save(S,1);B:=NewGroup;try S.Position:=0;S.Reads:=0;S.ReadFailure:=10;Raised:=False;
  try B.Load(S,1);except on E:EReadError do Raised:=True;end;Check(Raised);Check(B.Name='group');
 finally FreeGroup(B);end;
 finally S.Free;FreeGroup(A);end;end;
procedure Setup;
var M:TTestMember;
begin
 Clock:=TClock.Create;Clock.Time:=100;Owner:=TTestOwner.Create;Owner.Lookup:=TTestLookup.Create;Owner.Lookup.Objects:=TList.Create;Owner.Lookup.Wrong:=TObject.Create;
 M:=TTestMember.Create;M.Identifier:=111;M.Caption:='one';Owner.Lookup.Objects.Add(M);
 M:=TTestMember.Create;M.Identifier:=222;M.Caption:='two';Owner.Lookup.Objects.Add(M);
 GroupFixtureMode:=True;GroupHook:=Service;StateFixtureModels:=True;
end;
procedure Cleanup;
var I:Integer;
begin GroupFixtureMode:=False;GroupHook:=nil;StateFixtureModels:=False;Clock.Free;
 for I:=0 to Owner.Lookup.Objects.Count-1 do TObject(Owner.Lookup.Objects[I]).Free;
 Owner.Lookup.Wrong.Free;Owner.Lookup.Objects.Free;Owner.Lookup.Free;Owner.Free;
end;
begin Setup;try Layout;CurrentRoundTrips;Versions;MissingAndFailures;Writeln('checks ',Checks);finally Cleanup;end;end.
