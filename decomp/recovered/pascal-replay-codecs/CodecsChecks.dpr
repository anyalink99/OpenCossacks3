program CodecsChecks;
{$APPTYPE CONSOLE}
uses SysUtils, Classes, C3PacketCodecs, C3SaveReaders;
type
  TPacketAccess = class(TPacketWire);
  TObjectArray = array[0..63] of TObject;
  PObjectArray = ^TObjectArray;
  TFixtureList = class(TSaveList)
    Values: TObjectArray;
    procedure Clear48; override;
    procedure Clear; override;
  end;
var Checks, Models, Cleared, Saved, Loaded, Deleted, MetaLoads: Integer;
    LastValue, LastOption: Integer;
procedure Check(Value: Boolean; const Name: string);
begin Inc(Checks); if not Value then raise Exception.Create(Name); end;
procedure TFixtureList.Clear48;
begin Count := 0; Inc(Cleared); end;
procedure TFixtureList.Clear;
begin Clear48; end;
function RawPacketModel(const Op: ShortString; Packet: TPacketWire; Data: Pointer; Count: Integer): Integer;
var P: TPacketAccess; I,N: Integer; S:TStream;
begin
 Inc(Models); P := TPacketAccess(Packet); Result := 0;
 if Op = 'ReadTo' then begin
  if (P.FUnknown10 < 0) or (P.FUnknown10+Count > P.DataSize) then Exit;
  for I := Count-1 downto 0 do PByte(Integer(Data)+I)^ := P.FBuffer[P.FUnknown10+14+I];
  Inc(P.FUnknown10,Count); Result := 1;
 end else if Op = 'LoadFromStream' then begin
  { Explicit complete-input model. Does not model short reads or native SEH. }
  S := TStream(Data); P.Reserve(14); S.ReadBuffer(P.FBuffer[0],14);
  N := PWireHeader(Pointer(P.FBuffer)).PayloadSize;
  if N < 0 then raise Exception.Create('invalid fixture packet length');
  P.Reserve(N+14); S.ReadBuffer(P.FBuffer[14],N); P.FPosition := N+14; P.FUnknown10 := 0;
  Result := 1;
 end else raise Exception.Create('unexpected packet boundary '+string(Op));
end;
function NativeModel(const Op: ShortString; Instance: TObject; A,B: Integer): Integer;
var L:TFixtureList; V:Integer; S:TStream; N:TNamedItems;
begin
 Result := 0;
 if Op = 'TSaveList.Item' then begin L:=TFixtureList(Instance); Result:=Integer(L.Values[A]); end
 else if Op = 'TSaveList.Add' then begin L:=TFixtureList(Instance); L.Values[L.Count]:=TObject(A); Inc(L.Count); end
 else if Op = 'TSaveList.Pop' then begin L:=TFixtureList(Instance); Dec(L.Count); Result:=Integer(L.Values[L.Count]); end
 else if Op = 'TReplayMetadata.Clear' then Inc(Cleared)
 else if Op = 'TReplayMetadata.Load' then begin TStream(A).ReadBuffer(V,4); Check(V=$12345678,'metadata order'); Inc(MetaLoads); end
 else if Op = 'WriteZeros' then begin V:=0; while B>0 do begin TStream(A).WriteBuffer(V,1); Dec(B); end; end
 else if Op = 'EncodeIndex' then Result:=A*100+B
 else if (Op='TCountValue.SetCount') or (Op='TIndexValue.SetIndex') then LastValue:=A
 else if Op = 'TNamedItems.Item' then begin N:=TNamedItems(Instance); Result:=Integer(TFixtureList(N.Items).Values[A]); end
 else if (Op='TCameraCollection.Load') or (Op='TCameraCollection.Save') then begin LastOption:=B; if Op='TCameraCollection.Load' then Inc(Loaded) else Inc(Saved); end
 else if Pos('.Save',string(Op))>0 then begin V:=77; TStream(A).WriteBuffer(V,4); Inc(Saved); end
 else if Pos('.Load',string(Op))>0 then begin TStream(A).ReadBuffer(V,4); Check(V=77,'child load ordering'); Inc(Loaded); end
 else if Op='TBinaryItems.Delete' then begin TBinaryItems(Instance).Items.Delete(A); Inc(Deleted); end
 else if Op='TNamedItems.Delete' then begin Check(TNamedItems(Instance).Clearing,'clear flag'); Dec(TNamedItems(Instance).Items.Count); Inc(Deleted); end
 else if Op='TCollectionItem.Destroy' then Inc(Deleted)
 else raise Exception.Create('unexpected native boundary '+string(Op));
end;
procedure PacketChecks;
var P,Q:TPacketWriter; X,I,J,N:Integer; B:Byte; W:Word; C:AnsiChar; S,T:AnsiString;
    Stream:TMemoryStream; F:Single; Failed:Boolean; Bits:array[0..7]of Boolean;
const Lengths:array[0..7]of Integer=(0,1,254,255,256,1024,65535,65536);
begin
 P:=TPacketWriter.Create; Q:=TPacketWriter.Create; Stream:=TMemoryStream.Create;
 try
  Check(P.InstanceSize=24,'packet instance size'); Check(P.DataSize=0,'new payload length');
  Check(P.Capacity=0,'new capacity'); Check(P.CanWrite,'new writable');
  P.ResetPacket($1234); Check(P.Kind=$1234,'kind width'); Check(P.RouteA=0,'route A reset');
  P.SetRouteB($ABCD1234); Check(P.RouteB=$ABCD1234,'route B width');
  Check(not P.WriteAt(X,4,15),'write past current position');
  for I:=0 to 255 do begin
   P.ResetPacket(I); Check(P.WriteByte(I),'byte write'); Check(P.DataSize=1,'byte size');
   Check(P.ReadByte=I,'byte read wrapper with explicit raw model');
   X:=$78563412; Check(not P.ReadTo(@X,1),'raw model EOF'); Check(X=$78563412,'failed raw read does not write');
  end;
  for I:=0 to 7 do begin
   N:=Lengths[I]; S:=StringOfChar('x',N); P.ResetPacket(1);
   Check(P.WriteString(S),'string write'); J:=N; if J>65535 then J:=65535;
   Check(P.DataSize=J+2,'word string clamp');
   T:=P.ReadString; Check(Length(T)=J,'word string read'); Check(T=Copy(S,1,J),'word string content');
   P.ResetPacket(2); Check(P.WriteShortString(S),'short string write'); J:=N; if J>255 then J:=255;
   Check(P.DataSize=J+1,'byte string clamp'); Check(P.ReadShortString=Copy(S,1,J),'byte string read');
  end;
  P.ResetPacket(3); Check(P.WriteSmallInt(-32768),'smallint write'); Check(P.WriteWord(65535),'word write');
  Check(P.WriteChar(#255),'char write'); Check(P.ReadSmallInt=-32768,'signed smallint'); Check(P.ReadWord=65535,'unsigned word'); Check(P.ReadChar=#255,'char width');
  P.ResetPacket(4); X:=$12345678; P.WriteBytes(X,4); Check(P.ReadInteger=$12345678,'integer read');
  P.SetReadPosition(-1); Check(not P.ReadTo(@X,1),'negative cursor preserved');
  P.SetReadPosition(0); Check(P.ReadInteger=$12345678,'cursor reset');
  P.SetReadPosition(4); Check(TPacketAccess(P).FUnknown10=4,'end cursor setter ignored');
  P.ResetPacket(5); X:=$FF123456; P.WriteBytes(X,3); X:=-1; Check(P.ReadInt24To(X),'int24 success'); Check(X=$123456,'int24 zero extension');
  P.ResetPacket(6); P.WriteByte($A5); Check(P.BeginReadBits,'begin bits');
  for I:=0 to 7 do begin Bits[I]:=P.ReadBit; Check(Bits[I]=((($A5 shr I)and 1)<>0),'LSB-first read bit'); end;
  Check(P.EndReadBits,'end bits');
  P.ResetPacket(7); W:=32768; P.WriteBytes(W,2); F:=P.ReadPackedFloat(-10,10); Check(Abs(F-(32768/65535*20-10))<0.00001,'packed float expansion');
  P.ResetPacket(8); S:='retained'; T:=S; P.WriteString('changed'); Check(P.ReadStringTo(T),'read into shared string'); Check(S='retained','shared source string unchanged'); Check(T='changed','unique target buffer');
  Stream.Clear; Check(not P.SaveToStream(Stream),'native save Boolean compares total write against payload');
  Check(Stream.Size=P.DataSize+14,'stream includes 14-byte header'); Stream.Position:=0; Stream.ReadBuffer(X,4); Check(X=P.DataSize,'stream payload length header');
  Q.AssignPacket(P); Check(Q.DataSize=P.DataSize,'assign payload length'); Check(Q.Kind=P.Kind,'assign kind'); Check(Q.RouteB=P.RouteB,'assign route');
  P.ResetPacket(9); Check(Q.DataSize<>P.DataSize,'assign owns independent buffer');
  Q.AssignPacket(nil); Check(Q.DataSize=0,'assign nil reset');
  Stream.Clear; Check(Q.SaveToStream(Stream),'empty save true'); Check(Stream.Size=0,'empty save emits no header');
  P.ResetPacket(10); X:=42; P.WriteBytes(X,4); X:=17; Check(P.WriteAt(X,4,14),'overwrite existing payload'); P.SetReadPosition(0); Check(P.ReadInteger=17,'overwrite contents');
  Q.ResetPacket(11); Check(Q.WritePacket(P),'append packet payload'); Check(Q.DataSize=P.DataSize,'append excludes source header'); Check(Q.ReadInteger=17,'append payload bytes');
  Q.ResetRead; Check(not Q.CanWrite,'incomplete packet'); Check(Q.Kind=0,'reset read clears kind'); Check(TPacketAccess(Q).FUnknown10=-1,'reset read cursor');
  Failed:=False; PacketFixtureHook:=nil;
  try P.ReadByte; except on E:Exception do Failed:=True; end;
  Check(Failed,'retained raw backend fails closed without fixture'); PacketFixtureHook:=RawPacketModel;
 finally Stream.Free; Q.Free; P.Free; end;
end;
procedure StateChecks;
var W:TWaterFields; L,Pool,Packages,Pending:TFixtureList; Track:TTrackLists;
    D:TDecals; Decal:TDecal; V:TCountValue; Index:TIndexValue; C:TCameraState;
    R:TReplayState; Project:TReplayProject; Stream:TMemoryStream; P:TPacketWriter;
    X,I:Integer; Time:Double; F:Single; Flags:Byte; N:TNamedItems; Item:TNamedItem;
begin
 L:=TFixtureList.Create; Pool:=TFixtureList.Create; Packages:=TFixtureList.Create; Pending:=TFixtureList.Create;
 W:=TWaterFields.Create; D:=TDecals.Create; Track:=TTrackLists.Create; V:=TCountValue.Create;
 Index:=TIndexValue.Create; C:=TCameraState.Create; R:=TReplayState.Create; Project:=TReplayProject.Create;
 Stream:=TMemoryStream.Create; N:=TNamedItems.Create;
 try
  W.Items:=L; D.Items:=L; L.Data:=@L.Values[0]; N.Items:=L;
  Check(W.Count=0,'water count offset'); Check(W.Item(-1)=nil,'negative water index'); Check(W.Item(0)=nil,'empty water index');
  Stream.Clear; W.Save(Stream); Check(Stream.Size=4,'empty water count written');
  L.Values[0]:=TWaterItem.Create; L.Values[1]:=TWaterItem.Create; L.Count:=2;
  Check(W.Item(1)=L.Values[1],'water list callback'); Stream.Clear; Saved:=0; W.Save(Stream);
  Check((Stream.Size=12)and(Saved=2),'water writes count then two child callbacks');
  W.Clear; Check(L.Count=0,'water clear list after freeing children');
  Stream.Clear; V.Count:=123; V.Save(Stream); Stream.Position:=0; V.Load(Stream); Check(LastValue=123,'count value roundtrip via retained setter');
  Index.A:=12; Index.B:=34; Stream.Clear; Index.Save(Stream); Stream.Position:=0; Index.Load(Stream); Check(LastValue=1234,'index codec callback ABI');
  C.Items:=TCameraCollection.Create; C.Flag30:=True; Stream.Clear; C.Save(Stream,23); Check(LastOption=23,'camera option is integer'); Check(Stream.Size=1,'camera flag width');
  Stream.Position:=0; C.Flag30:=False; C.Load(Stream,17); Check(C.Flag30,'camera flag load'); Check(LastOption=17,'camera load option'); C.Items.Free;
  Decal:=TDecal.Create; L.Values[0]:=Decal; L.Count:=1; Decal.Parent:=W;
  Stream.Clear; D.Save(Stream); Check(Stream.Size=8,'parented decal excluded'); Stream.Position:=0; Stream.ReadBuffer(X,4); Check(X=0,'filtered decal count');
  Decal.Parent:=nil; Stream.Clear; D.Save(Stream); Check(Stream.Size=12,'unparented decal included'); Decal.Free; L.Count:=0;
  Item:=TNamedItem.Create; Item.Transient:=True; L.Values[0]:=Item; L.Count:=1;
  Stream.Clear; N.Save(Stream); Check(Stream.Size=4,'transient sound omitted'); Stream.Position:=0; Stream.ReadBuffer(X,4); Check(X=1,'native sound count is unfiltered'); Item.Free; L.Count:=0;
  PacketPool:=Pool; R.Packages:=Packages; R.Pending:=Pending; R.Writer:=TPacketWriter.Create; R.Metadata:=TReplayMetadata.Create; R.Project:=Project;
  DefaultVersion:=2; DefaultMin:=-100; DefaultMax:=100; R.Reset;
  Check((R.Version=2)and(R.MinValue=-100)and(R.MaxValue=100),'replay reset defaults'); Check(R.Writer.Kind=1200,'replay writer kind');
  R.Flag132:=True; R.Clear; Check(R.Flag130,'clear restores recording flag');
  P:=AcquirePacket; Check(P.InstanceSize=24,'pool empty creates packet'); ReleasePacket(P); Check(Pool.Count=1,'release puts packet into pool');
  Check(AcquirePacket=P,'pool reuses same packet'); Check(Pool.Count=0,'pool pop count');
  R.Time108:=12.5; P.ResetPacket(7); Check(not R.Append(P),'empty package omitted'); P.WriteByte(9); Check(R.Append(P),'nonempty package appended'); Check(Packages.Count=1,'append collection');
  Check(TReplayPacketTag(P).TimeTag=12.5,'packet timestamp tag is Single'); Check(R.TotalPayloadBytes=1,'payload sum excludes header'); Packages.Count:=0;
  Stream.Clear; X:=$12345678; Stream.WriteBuffer(X,4); Time:=321.5; Stream.WriteBuffer(Time,8); X:=2; Stream.WriteBuffer(X,4);
  F:=50; Stream.WriteBuffer(F,4); F:=-50; Stream.WriteBuffer(F,4); X:=0; for I:=1 to 24 do Stream.WriteBuffer(X,4);
  X:=1; Stream.WriteBuffer(X,4); X:=$DEADBEEF; Stream.WriteBuffer(X,4); P.SaveToStream(Stream); Stream.Position:=0;
  Project.RecordKind:=2; R.Load(Stream); Check(MetaLoads=1,'replay metadata callback'); Check(R.Time110=321.5,'recorded total time'); Check(R.Time108=0,'replay cursor timestamp reset');
  Check((R.MinValue=-100)and(R.MaxValue=100),'invalid recorded range defaults'); Check(Packages.Count=1,'record package loaded');
  Check(TPacketWire(Packages.Values[0]).PacketTag=$DEADBEEF,'record package tag'); Check(Stream.Position=Stream.Size,'record load consumes reserved 96 bytes');
  TPacketWire(Packages.Values[0]).Free; Packages.Count:=0; P.Free;
  R.Writer.Free; R.Metadata.Free;
 finally
  PacketPool:=nil; N.Free; Stream.Free; Project.Free; R.Free; C.Free; Index.Free; V.Free; Track.Free; D.Free; W.Free;
  Pending.Free; Packages.Free; Pool.Free; L.Free;
 end;
end;
begin
 try
  PacketFixtureHook:=RawPacketModel; SaveFixtureHook:=NativeModel;
  PacketChecks; StateChecks;
  WriteLn('checks ',Checks,' raw_models ',Models);
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message); Halt(1); end; end;
end.
