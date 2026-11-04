program ChildChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3ChildStreams,C3ChildValues,C3StateWire;
const ExpectedRotationXFromY=False;
type
 TAction=procedure(Stream:TStream)of object;
 TCheckedStream=class(TMemoryStream)
  Reads,Writes,FailRead,FailWrite:Integer;
  function Read(var Buffer;Count:Longint):Longint;override;
  function Write(const Buffer;Count:Longint):Longint;override;
 end;
 TGrid=class(TBinaryFormation) Data:array of array of Boolean;end;
 TMembers=class(TExtraMembers) Items:TList;procedure Clear;override;end;
var Checks,Clears,CacheAdds,PartCalls,CommandCalls:Integer;A,B:TObject;
 MemberA,MemberB:TExtraMember;ExtraMembers:TMembers;
procedure Check(Value:Boolean);
begin Inc(Checks);if not Value then raise Exception.Create('Check '+IntToStr(Checks));end;
function TCheckedStream.Read(var Buffer;Count:Longint):Longint;
begin Inc(Reads);if Reads=FailRead then raise EReadError.Create('owned read failure');Result:=inherited Read(Buffer,Count);end;
function TCheckedStream.Write(const Buffer;Count:Longint):Longint;
begin Inc(Writes);if Writes=FailWrite then raise EWriteError.Create('owned write failure');Result:=inherited Write(Buffer,Count);end;
procedure TMembers.Clear;begin Items.Clear;Count:=0;end;
procedure Marker(Stream:TStream;N:Integer;Writing:Boolean);
var V:Integer;
begin if Writing then Stream.WriteBuffer(N,4)else begin Stream.ReadBuffer(V,4);Check(V=N);end;end;
function MovementHook(Op:TChildOperation;Instance:TObject;X,Y,Z:Pointer):Pointer;
var G:TGrid;M:TMovement;I:Integer;
begin Result:=nil;case Op of
 coMovementClear:begin M:=TMovement(Instance);SetLength(M.Cells,0);Inc(Clears);end;
 coFindMember:case Integer(X)of 3:Result:=A;7:Result:=B;end;
 coMemberIndex:if X=Pointer(A)then Result:=Pointer(3)else if X=Pointer(B)then Result:=Pointer(7)else Result:=Pointer(-1);
 coResizeGrid:begin
  G:=TGrid(Instance);Check((Integer(X)>=0)and(Integer(X)<=8)and(Integer(Y)>=0)and(Integer(Y)<=8));
  G.Height:=Integer(X);G.Width:=Integer(Y);SetLength(G.Data,G.Height,G.Width);
 end;
 coReadCell:if TGrid(Instance).Data[Integer(X),Integer(Y)]then Result:=Pointer(1);
 coWriteCell:TGrid(Instance).Data[Integer(X),Integer(Y)]:=Integer(Z)<>0;
 else raise Exception.Create('Unexpected movement hook');end;
end;
function ValueHook(Op:TValuesOperation;Instance:TObject;X,Y:Pointer):Pointer;
var N:Integer;Entry:TCacheEntry;
begin Result:=nil;case Op of
 voPartSave:begin Inc(PartCalls);Marker(TStream(X),$12345678,True);end;
 voPartLoad:begin Inc(PartCalls);Marker(TStream(X),$12345678,False);end;
 voMachineSave:Marker(TStream(X),$23456789,True);
 voMachineLoad:Marker(TStream(X),$23456789,False);
 voCacheClear:begin Inc(Clears);CacheAdds:=0;end;
 voCacheAdd:begin Inc(CacheAdds);Result:=TCacheEntry.Create;end;
 voEntryLoad:begin Marker(TStream(X),$456789AB,False);Instance.Free;end;
 voExtraItem:Result:=TMembers(Instance).Items[Integer(X)];
 voExtraAdd:begin TMembers(Instance).Items.Add(X);Inc(TMembers(Instance).Count);end;
 voExtraFind:if PAnsiString(X)^=MemberA.Name then Result:=MemberA else if PAnsiString(X)^=MemberB.Name then Result:=MemberB;
 voExtraIndex:Result:=Pointer(17);
 voCommandsSave:begin Inc(CommandCalls);Check(Integer(Y)=0);Marker(TStream(X),$33445566,True);end;
 voCommandsLoad:begin Inc(CommandCalls);Check(Integer(Y)=0);Marker(TStream(X),$33445566,False);end;
 else raise Exception.Create('Unexpected values hook');end;
end;
procedure Faults(Save,Load:TAction);
var Good,Bad:TCheckedStream;I,Reads,Writes:Integer;Failed:Boolean;
begin
 Good:=TCheckedStream.Create;Bad:=TCheckedStream.Create;
 try
  Save(Good);Writes:=Good.Writes;Good.Position:=0;Load(Good);Reads:=Good.Reads;Check(Good.Position<=Good.Size);
  for I:=1 to Writes do begin
   Bad.Clear;Bad.Writes:=0;Bad.FailWrite:=I;Failed:=False;
   try Save(Bad);except on E:EWriteError do Failed:=True;end;Check(Failed);
  end;
  for I:=1 to Reads do begin
   Good.Position:=0;Good.Reads:=0;Good.FailRead:=I;Failed:=False;
   try Load(Good);except on E:EReadError do Failed:=True;end;Check(Failed);
  end;
 finally Bad.Free;Good.Free;end;
end;
procedure Movement;
var M,N:TMovement;S:TMemoryStream;X,Y,V,I:Integer;
begin
 M:=TMovement.Create;N:=TMovement.Create;S:=TMemoryStream.Create;
 try
  Check(Cardinal(@M.Width)-Cardinal(M)=$14);Check(Cardinal(@M.Owner)-Cardinal(M)=$20);
  Check(Cardinal(@M.FirstX)-Cardinal(M)=$3C);Check(Cardinal(@M.LastY)-Cardinal(M)=$44);
  M.Width:=3;M.Height:=2;M.Value00C:=$1020304;M.Value010:=-9;M.Value01D:=True;
  M.Value030:=123;M.Value034:=456;M.Value038:=True;
  SetLength(M.Cells,2,3);M.Cells[0,0]:=A;M.Cells[0,2]:=B;M.Cells[1,1]:=A;
  M.Save(S);Check(S.Size=53);S.Position:=0;S.ReadBuffer(V,4);Check(V=3);S.ReadBuffer(V,4);Check(V=2);
  S.Position:=29;for I:=0 to 5 do begin S.ReadBuffer(V,4);case I of 0,4:Check(V=3);2:Check(V=7);else Check(V=-1);end;end;
  S.Position:=0;N.Load(S);Check((N.Width=3)and(N.Height=2));Check(N.Cells[0,0]=A);Check(N.Cells[0,1]=nil);Check(N.Cells[0,2]=B);
  Check(N.Cells[1,1]=A);Check((N.FirstX=0)and(N.LastX=2)and(N.FirstY=0)and(N.LastY=1));
  Check((N.Value04C=-1)and(N.Value050=-1)and(N.Value054=-1)and(N.Value058=-1));
  Check((N.Value00C=M.Value00C)and(N.Value010=-9)and N.Value01D and N.Value038);
  Faults(M.Save,N.Load);
  S.Clear;M.Width:=0;M.Height:=0;SetLength(M.Cells,0);M.Save(S);Check(S.Size=29);S.Position:=0;N.Load(S);Check(Length(N.Cells)=0);
 finally S.Free;N.Free;M.Free;end;
end;
procedure BinaryGrid;
var G,H:TGrid;S:TMemoryStream;R,C,V:Integer;Flag:Byte;
begin G:=TGrid.Create;H:=TGrid.Create;S:=TMemoryStream.Create;try
 Check(Cardinal(@G.Width)-Cardinal(G)=8);Check(Cardinal(@G.Enabled)-Cardinal(G)=16);
 G.Resize(2,3);G.Enabled:=True;for R:=0 to 1 do for C:=0 to 2 do G.Data[R,C]:=((R+C)mod 2)=0;
 G.Save(S);Check(S.Size=15);S.Position:=0;S.ReadBuffer(V,4);Check(V=2);S.ReadBuffer(V,4);Check(V=3);
 for R:=0 to 1 do for C:=0 to 2 do begin S.ReadBuffer(Flag,1);Check(Boolean(Flag)=G.Data[R,C]);end;
 S.Position:=0;H.Load(S);Check((H.Height=2)and(H.Width=3)and H.Enabled);
 for R:=0 to 1 do for C:=0 to 2 do Check(H.Data[R,C]=G.Data[R,C]);
 Faults(G.Save,H.Load);G.Save(nil);H.Load(nil);Check(True);
 G.Resize(0,0);S.Clear;G.Save(S);Check(S.Size=9);S.Position:=0;H.Load(S);Check((H.Height=0)and(H.Width=0));
 finally S.Free;H.Free;G.Free;end;end;
procedure Formation;
var F,G:TFormation;S:TMemoryStream;Mask,I:Integer;Raw,Expected:Byte;V:Single;
begin F:=TFormation.Create;G:=TFormation.Create;S:=TMemoryStream.Create;try
 Check(Cardinal(@F.Rotation)-Cardinal(F)=$24);Check(Cardinal(@F.Value029)-Cardinal(F)=$29);
 F.Value01C:=1.25;F.Value020:=-2.5;F.Value014:=3.75;F.Value027:=True;F.Value028:=False;F.Value029:=True;
 for Mask:=0 to 255 do begin
  Raw:=Mask and 7;Move(Raw,F.Rotation,1);Raw:=(Mask shr 3)and 7;Move(Raw,F.Translation,1);Raw:=(Mask shr 6)and 3;Move(Raw,F.Scale,1);
  S.Clear;F.Save(S);Check(S.Size=23);S.Position:=0;S.ReadBuffer(V,4);Check(V=1.25);S.ReadBuffer(V,4);Check(V=-2.5);S.ReadBuffer(V,4);Check(V=3.75);
  for I:=0 to 7 do begin S.ReadBuffer(Raw,1);Expected:=(Mask shr I)and 1;if(I=0)and ExpectedRotationXFromY then Expected:=(Mask shr 1)and 1;Check(Raw=Expected);end;
  Raw:=$F8;Move(Raw,G.Rotation,1);Move(Raw,G.Translation,1);Raw:=$FC;Move(Raw,G.Scale,1);
  S.Position:=0;G.Load(S);Move(G.Rotation,Raw,1);Expected:=$F8 or(Mask and 7);if ExpectedRotationXFromY then Expected:=(Expected and $FE)or((Mask shr 1)and 1);Check(Raw=Expected);
  Move(G.Translation,Raw,1);Check(Raw=($F8 or((Mask shr 3)and 7)));Move(G.Scale,Raw,1);Check(Raw=($FC or((Mask shr 6)and 3)));
  Check(G.Value027 and not G.Value028 and G.Value029);
 end;
 Faults(F.Save,G.Load);F.Save(nil);G.Load(nil);Check(True);
 finally S.Free;G.Free;F.Free;end;end;
procedure Values;
var S:TMemoryStream;Sky,Other:TSkyItem;Item,CopyItem:TBinaryItem;Track,CopyTrack:TTrackNode;W:TWaterItem;P:TWaterPosition;Cache:TCache;
 V,N,I:Integer;F:Single;
begin S:=TMemoryStream.Create;Sky:=TSkyItem.Create;Other:=TSkyItem.Create;Item:=TBinaryItem.Create;CopyItem:=TBinaryItem.Create;
 Track:=TTrackNode.Create;CopyTrack:=TTrackNode.Create;W:=TWaterItem.Create;P:=TWaterPosition.Create;Cache:=TCache.Create;
 Track.Names:=TStringList.Create;CopyTrack.Names:=TStringList.Create;
 try
  Check(Cardinal(@Sky.Color)-Cardinal(Sky)=$18);Check(Cardinal(@Item.Part)-Cardinal(Item)=$18);
  Check(Cardinal(@Track.SavedPosition)-Cardinal(Track)=$50);Check(Cardinal(@W.Name)-Cardinal(W)=$A0);
  Sky.Color.X:=1;Sky.Color.Y:=2;Sky.Color.Z:=3;Sky.Color.W:=4;Sky.Value00C:=5;Sky.Value010:=6;Sky.Value014:=7;
  Sky.Save(S);Check(S.Size=28);S.Position:=0;for I:=1 to 7 do begin S.ReadBuffer(F,4);Check(F=I);end;
  S.Position:=0;Other.Load(S);Check((Other.Color.Z=3)and(Other.Value014=7));Faults(Sky.Save,Other.Load);Sky.Save(nil);Other.Load(nil);
  Item.Name:='binary'+#0+'name';Item.Text:='payload';Item.Enabled:=True;Item.Active:=False;
  S.Clear;Item.Save(S);S.Position:=0;CopyItem.Load(S);Check(CopyItem.Name=Item.Name);Check(CopyItem.Text='payload');Check(CopyItem.Enabled and not CopyItem.Active);Check(PartCalls=2);
  Faults(Item.Save,CopyItem.Load);Item.Save(nil);CopyItem.Load(nil);
  Track.Name:='node';Track.Text:='state';Track.Position.X:=1;Track.Position.Y:=2;Track.Position.Z:=3;Track.Value020:=77;Track.Names.Add('left');Track.Names.Add('right'+#0+'tail');
  S.Clear;Track.Save(S);S.Position:=0;CopyTrack.Load(S);Check(CopyTrack.Name='node');Check(CopyTrack.Text='state');Check(CopyTrack.Value020=77);Check(CopyTrack.SavedPosition.Z=3);Check(CopyTrack.Names.Count=2);Check(CopyTrack.Names[1]=Track.Names[1]);
  Faults(Track.Save,CopyTrack.Load);Track.Save(nil);CopyTrack.Load(nil);
  W.Position:=P;W.Name:='water';W.Value0A4:=11;W.Value0A8:=12;P.X:=13;P.Y:=14;P.Z:=15;
  S.Clear;W.Save(S);S.Position:=0;Check(ReadString(S)='water');S.ReadBuffer(V,4);Check(V=11);S.ReadBuffer(V,4);Check(V=12);S.ReadBuffer(F,4);Check(F=14);S.ReadBuffer(F,4);Check(F=13);S.ReadBuffer(F,4);Check(F=15);W.Save(nil);
  Cache.Load(nil);Check(CacheAdds=0);S.Clear;N:=3;S.WriteBuffer(N,4);for I:=1 to N do Marker(S,$456789AB,True);S.Position:=0;Cache.Load(S);Check(CacheAdds=3);Check(S.Position=S.Size);
  S.Clear;N:=-1;S.WriteBuffer(N,4);S.Position:=0;Cache.Load(S);Check(CacheAdds=0);
 finally CopyTrack.Names.Free;Track.Names.Free;Cache.Free;P.Free;W.Free;CopyTrack.Free;Track.Free;CopyItem.Free;Item.Free;Other.Free;Sky.Free;S.Free;end;
end;
procedure Extras;
var E,F:TExtraItem;L,M:TMembers;Owner:TExtraOwner;Lib:TExtraLibrary;Names:TExtraNames;Items:TExtraList;S:TMemoryStream;I:Integer;
begin
 E:=TExtraItem.Create;F:=TExtraItem.Create;L:=TMembers.Create;M:=TMembers.Create;L.Items:=TList.Create;M.Items:=TList.Create;
 Owner:=TExtraOwner.Create;Lib:=TExtraLibrary.Create;Names:=TExtraNames.Create;Items:=TExtraList.Create;S:=TMemoryStream.Create;
 try
  Check(Cardinal(@E.Commands)-Cardinal(E)=$9C);Check(Cardinal(@E.Owner)-Cardinal(E)=$A0);Check(Cardinal(@MemberA.ExtraIndex)-Cardinal(MemberA)=$154);
  Owner.Items:=Items;Owner.LibraryView:=Lib;Lib.Names:=Names;E.Members:=L;F.Members:=M;E.Owner:=Owner;F.Owner:=Owner;
  E.Name:='army';L.Items.Add(MemberA);L.Items.Add(MemberB);L.Count:=2;
  for I:=0 to 47 do E.Values00C[I]:=I+1;for I:=0 to 11 do E.Values06C[I]:=100+I;
  S.Clear;E.Save(S);S.Position:=0;F.Load(S);Check(F.Name='army');Check(M.Count=2);Check(M.Items[0]=MemberA);Check(M.Items[1]=MemberB);Check(MemberA.ExtraIndex=17);Check(MemberB.ExtraIndex=17);
  Check(CompareMem(@E.Values00C,@F.Values00C,48));Check(CompareMem(@E.Values06C,@F.Values06C,12));Check(S.Position=S.Size);Check(CommandCalls=2);
  Faults(E.Save,F.Load);E.Save(nil);F.Load(nil);
  S.Clear;E.Save(S);MemberB.Name:='missing';S.Position:=0;F.Load(S);Check(M.Count=1);MemberB.Name:='member-b';
 finally S.Free;Items.Free;Names.Free;Lib.Free;Owner.Free;M.Items.Free;L.Items.Free;M.Free;L.Free;F.Free;E.Free;end;
end;
begin
 ChildHook:=MovementHook;ValuesHook:=ValueHook;StateFixtureModels:=True;A:=TObject.Create;B:=TObject.Create;
 MemberA:=TExtraMember.Create;MemberB:=TExtraMember.Create;MemberA.Name:='member-a';MemberB.Name:='member-b';
 try Movement;BinaryGrid;Formation;Values;Extras;Writeln('checks ',Checks);
 finally MemberB.Free;MemberA.Free;B.Free;A.Free;end;
end.
