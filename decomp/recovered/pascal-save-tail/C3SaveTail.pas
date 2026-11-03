unit C3SaveTail;
{$W-}
interface
uses Classes,SysUtils,C3PacketCodecs,C3SaveReaders,C3StateHelpers,
 C3CameraArchive,C3TerrainArchive,C3LibraryArchive,C3ScriptArchive,C3ReplayPackages;
type
 TStreamArg=record Value:TStream;end;
 TBinaryArg=packed record Value:Boolean;end;
 TObjectListView=class Gap004:Integer;Data:Pointer;Count:Integer;end;
 TTrackListsTail=class(TTrackLists) procedure LoadTail(Stream:TStreamArg);end;
 TDecalsTail=class(TDecals) procedure LoadTail(Stream:TStreamArg);end;
 TReplayTail=class(TReplayState) function PackageTail(const Index:Integer):Pointer;end;
 TCompositeTail=class(TCompositeView)
  procedure Refresh;override;abstract;
  procedure SetA0Tail(Value:Integer);procedure SetACTail(Value:Integer);
  procedure SetB4Tail(Value:Integer);procedure SetC0Tail(Value:Integer);
  procedure SetModeTail(Value:Byte);
 end;
 TCameraViewTail=class(TCameraView)
  procedure Refresh;override;abstract;
  procedure SetA4Tail(Value:Integer);procedure SetACTail(Value:Integer);
  procedure SetB0Tail(Value:Boolean);procedure SetF0Tail(Value:Integer);
 end;
 TCameraTail=class(TCameraArchive)
  function TargetXTail:Single;function TargetYTail:Single;function TargetZTail:Single;
 end;
 TTerrainTail=class(TTerrainData) function TileTail(X,Y:Integer):TTile;end;
 TLibraryTail=class(TLibraryArchive) procedure SaveTail(const Stream:TStream;Binary:TBinaryArg);end;
 TListOwner=class Gap004:array[0..63]of Byte;Items:TObjectListView;end;
 TEnvironmentTail=class Owner:TListOwner;function ItemTail(const Index:Integer):Pointer;end;
 TPoolTail=class Items:TObjectListView;function ItemTail(const Index:Integer):Pointer;end;
 TScenarioTail=class Items:TObjectListView;function ItemTail(const Index:Integer):Pointer;end;
var TailDefaultTile:PTile;TailDocumentClass:TDocumentClass;
{$W+}
function PackWordsTail(A,B:SmallInt):Integer;
function PackFlagsTail(A,B:Byte):SmallInt;
{$W-}
function ListItem(const List:TObjectListView;Index:Integer):TObject;
procedure TrackLoad(Node:TTrackList;Stream:TStream);
procedure DecalLoad(Node:TDecal;Stream:TStream);
procedure DocumentBinary(Doc:TParserDocument;Stream:TStream);
procedure DocumentText(Doc:TParserDocument;Stream:TStream);
implementation
function ListItem(const List:TObjectListView;Index:Integer):TObject;begin Result:=TSaveList(List).Item(Index);end;
procedure TrackLoad(Node:TTrackList;Stream:TStream);begin Node.Load(Stream);end;
procedure DecalLoad(Node:TDecal;Stream:TStream);begin Node.Load(Stream);end;
procedure DocumentBinary(Doc:TParserDocument;Stream:TStream);begin Doc.WriteBinary(Stream);end;
procedure DocumentText(Doc:TParserDocument;Stream:TStream);begin Doc.WriteText(Stream);end;
{$W+}
function PackWordsTail(A,B:SmallInt):Integer;
begin TWordPair(Result)[0]:=A;TWordPair(Result)[1]:=B;end;
function PackFlagsTail(A,B:Byte):SmallInt;
begin TBytePair(Result)[0]:=A;TBytePair(Result)[1]:=B;end;
{$W-}
procedure TCompositeTail.SetA0Tail(Value:Integer);begin F0A0:=Value;Self.Refresh;end;
procedure TCompositeTail.SetACTail(Value:Integer);begin F0AC:=Value;Self.Refresh;end;
procedure TCompositeTail.SetB4Tail(Value:Integer);begin F0B4:=Value;Self.Refresh;end;
procedure TCompositeTail.SetC0Tail(Value:Integer);begin F0C0:=Value;Self.Refresh;end;
procedure TCompositeTail.SetModeTail(Value:Byte);begin if Mode<>Value then begin Mode:=Value;Self.Refresh;end;end;
procedure TCameraViewTail.SetA4Tail(Value:Integer);var V:Integer;begin if Value<>F0A4 then begin V:=Value;F0A4:=V;F0A8:=F0A4;Self.Refresh;end;end;
procedure TCameraViewTail.SetACTail(Value:Integer);begin if Value<>F0AC then begin F0AC:=Value;Self.Refresh;end;end;
procedure TCameraViewTail.SetB0Tail(Value:Boolean);begin if Value<>FlagB0 then begin FlagB0:=Value;Self.Refresh;end;end;
procedure TCameraViewTail.SetF0Tail(Value:Integer);begin F0F0:=Value;Self.Refresh;end;
function TCameraTail.TargetXTail:Single;begin Result:=Target.Position.Vector.X;end;
function TCameraTail.TargetYTail:Single;begin Result:=Target.Position.Vector.Z;end;
function TCameraTail.TargetZTail:Single;begin Result:=Target.Position.Vector.Y;end;
function TPoolTail.ItemTail(const Index:Integer):Pointer;var Obj:TPoolTail;I:Integer;begin I:=Index;Obj:=Self;Result:=Pointer(ListItem(Obj.Items,I));end;
function TScenarioTail.ItemTail(const Index:Integer):Pointer;var Obj:TScenarioTail;I:Integer;begin I:=Index;Obj:=Self;Result:=Pointer(ListItem(Obj.Items,I));end;
function TReplayTail.PackageTail(const Index:Integer):Pointer;
begin if(Index>=0)and(Index<Packages.Count)then begin Result:=Pointer(ListItem(TObjectListView(Packages),Index));Exit;end;Result:=nil;end;
function TEnvironmentTail.ItemTail(const Index:Integer):Pointer;
begin if Owner<>nil then begin if(Index>=0)and(Index<Owner.Items.Count)then Result:=Pointer(ListItem(Owner.Items,Index))else begin Result:=nil;Exit;end;end else Result:=nil;end;
function TTerrainTail.TileTail(X,Y:Integer):TTile;
begin if(X>-1)and(X<Width)and(Y>-1)and(Y<Height)then Result:=Tiles^[X]^[Y]else Result:=TailDefaultTile^;end;
procedure TLibraryTail.SaveTail(const Stream:TStream;Binary:TBinaryArg);
var Doc:TParserDocument;
begin Doc:=TailDocumentClass.Create;WriteParser(Doc.Add(0,0,0,0));if Binary.Value then DocumentBinary(Doc,Stream)else DocumentText(Doc,Stream);Doc.Free;end;
procedure TTrackListsTail.LoadTail(Stream:TStreamArg);
var Count,I:Integer;
begin if Stream.Value<>nil then begin Clear;Stream.Value.Read(Count,4);for I:=0 to Count-1 do TrackLoad(AddList,Stream.Value);Stream.Value.Read(Value1C,4);end;end;
procedure TDecalsTail.LoadTail(Stream:TStreamArg);
var Count,I:Integer;
begin Clear;Stream.Value.Read(Count,4);for I:=0 to Count-1 do DecalLoad(Add,Stream.Value);Stream.Value.Read(Value1C,4);end;
end.
