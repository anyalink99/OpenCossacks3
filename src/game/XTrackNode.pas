unit XTrackNode;

interface

uses OSWVectorTypes, OSWSerializer, Classes, OSWPersistentClasses, OSWGeometry, OSWVectorLists, XDecal, XDecalSet;

type
  TXTrackNode = class(TObject) // @size $68
  public
    ID: Integer; // @offset $04
    FName: AnsiString; // @offset $08
    GroupName: AnsiString; // @offset $0C
    Position: TVector3f; // @offset $10
    Weight: Single; // @offset $1C
    Kind: Integer; // @offset $20
    LinkNames: TStringList; // @offset $24
    Links: TList; // @offset $28
    DirectionLimited: Boolean; // @offset $2C
    DirectionOrigin: TVector3f; // @offset $30
    Direction: TVector3f; // @offset $3C
    DirectionAngle: Single; // @offset $48
    FEnabled: Boolean; // @offset $4C
    AdjustedPosition: TVector3f; // @offset $50
    Cost: Single; // @offset $5C
    Visited: Boolean; // @offset $60
    Previous: TXTrackNode; // @offset $64
    constructor Create; virtual; // @addr $7E4634 @slot $00
    destructor Destroy; reintroduce; virtual; // @addr $7E471C @slot $04
    procedure SetPosition(Value: TVector3f); // @addr $7E4758 @ida "void __usercall $name(TXTrackNode *Self@<eax>, TVector3f *Value@<edx>);"
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @addr $7E4794
    procedure SaveToBinStream(Stream: TStream); // @addr $7E487C
    procedure DeleteNeighbourNode(Node: TXTrackNode); // @addr $7E4954
    function GetNeighbourNode(Index: Integer): TXTrackNode; // @addr $7E4994
  published
    property IndexNode: Integer read ID write ID;
    property Name: AnsiString read FName write FName;
    property Group: AnsiString read GroupName write GroupName;
    property DistFactor: Single read Weight write Weight;
    property Layer: Integer read Kind write Kind;
    property NeighbourNames: TStringList read LinkNames write LinkNames;
    property NeighbourNodes: TList read Links write Links;
    property Bounded: Boolean read DirectionLimited write DirectionLimited;
    property FOV: Single read DirectionAngle write DirectionAngle;
    property Enabled: Boolean read FEnabled write FEnabled;
    property Distance: Single read Cost write Cost;
    property Checked: Boolean read Visited write Visited;
    property PrevNode: TXTrackNode read Previous write Previous;
  end;

  TXTrackNodeList = class(TPersistentObjectList) // @size $28
  public
    Path: TAffineVectorList; // @offset $1C
    PositionSpread: Single; // @offset $20
    PathCost: Single; // @offset $24
    constructor Create; override; // @addr $7E49BC @slot $0C
    destructor Destroy; override; // @addr $7E4A0C
    function GetTrackNode(Index: Integer): TXTrackNode; // @addr $7E4A40
    procedure DeleteTrackNode(Index: Integer); // @addr $7E4A64
    procedure DoCachingIndicies; // @addr $7E4AFC
    function AddTrackNode: TXTrackNode; overload; // @addr $7E4B18
    function AddTrackNode(const GroupName: AnsiString; X, Y, Z: Single; Kind: Integer; ReuseExisting: Boolean): TXTrackNode; overload; // @addr $7E4BA4 @identity AddTrackNodeAt
    function IndexOf(Node: TXTrackNode): Integer; // @addr $7E4C6C
    function GetTrackNodeByName(Value: AnsiString): TXTrackNode; // @addr $7E4CA8
    function GetTrackNodeByPosition(Position: TVector3f): TXTrackNode; // @addr $7E4D2C @ida "TXTrackNode *__usercall $name@<eax>(TXTrackNodeList *Self@<eax>, TVector3f *Position@<edx>);"
    function GetIndexByTrackNode(Node: TXTrackNode): Integer; // @addr $7E4D78
    procedure LoadFromBinStream(Stream: TStream); // @addr $7E4DA8
    procedure SaveToBinStream(Stream: TStream); // @addr $7E4E0C
    procedure FindNeighbourNodesByNames; // @addr $7E4E68
    procedure ReflectTrackNodeConnections; // @addr $7E4F34
    procedure MergeTrackNodes(MaxDistance: Single); // @unbound
    procedure BreakConnectionsByTrackNodes(MaxDistance: Single); // @addr $7E4FF8
    procedure ClearByGroup(const GroupName: AnsiString); // @addr $7E5220
    function TrackNodesDist(First, Second: TXTrackNode): Single; // @addr $7E526C
    function GetTrackNodePath(StartIndex, EndIndex: Integer; ClearPath: Boolean): Boolean; overload; // @addr $7E52A4
    function GetTrackNodePath(Start, Finish: TXTrackNode; ClearPath: Boolean): Boolean; overload; // @addr $7E56BC @identity GetTrackNodePathByNodes
    function PathExist(Start, Finish: TXTrackNode): Boolean; // @addr $7E56FC
    function GetSimplePointsPath(const StartPosition, EndPosition: TVector3f; AddEndPosition: Boolean; StartKind, EndKind: Integer): Boolean; // @addr $7E580C
    function GetNearestTrackNode(X, Z: Single; Kind: Integer): TXTrackNode; // @addr $7E5890
    procedure OffsetTrackNodePositions; // @addr $7E594C
    procedure MakeTrace(Group: TObject; Points: TAffineVectorList); // @addr $7E59F0
    function GetPointsGroupPath(Group: TObject; StartPosition, EndPosition: TAffineVector): Boolean; // @addr $7E5AA4 @ida "bool __userpurge $name@<al>(void *Self@<eax>, void *Group@<edx>, float *StartPosition@<ecx>, float *EndPosition@<^0>);"
    procedure AddConnection(First, Second: TXTrackNode); // @addr $7E5C58
    procedure AddOneSideConnection(First, Second: TXTrackNode); // @addr $7E5CB0
    function GetLayerTrackNodesCount(Kind: Integer): Integer; // @addr $7E5CE4
    function GetTrackNodeByLayerByIndex(Kind, Index: Integer): TXTrackNode; // @addr $7E5D1C
    procedure DeleteWrongTrackPoints(const Position: TVector3f); // @addr $7E5D78
    function GetTrackNodesCountByGroup(const GroupName: AnsiString): Integer; // @addr $7E5E24
    function IsPositionInTrackNodeArea(X, Z: Single; Node: TXTrackNode): Boolean; // @addr $7E5E64
    function GetIndexByName(Name: AnsiString): Integer; // @unbound
    function GetTrackNodePath(const StartName, EndName: AnsiString; ClearPath: Boolean): Boolean; overload; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure DeleteRepeatingTrackNodes; // @unbound
    function GetNormalPathBetweenTrackNodes(StartIndex, EndIndex: Integer; Group: TObject; Points: TAffineVectorList): Boolean; // @unbound
    procedure CopyTrackPointsToGameObject(Obj: TObject; ClearPoints: Boolean); // @unbound
    function GetPointsPath(StartPosition, EndPosition: TVector3f): Boolean; // @unbound
  published
    property TrackPoints: TAffineVectorList read Path write Path;
    property Offset: Single read PositionSpread write PositionSpread;
    property PathLength: Single read PathCost write PathCost;
  end;

  TXTrackNodeSet = class(TPersistentObjectList) // @size $20
  public
    SelectedIndex: Integer; // @offset $1C
    constructor Create; override; // @addr $7E5EF4 @slot $0C
    destructor Destroy; override; // @addr $7E5F30
    function GetTrackNodeList(Index: Integer): TXTrackNodeList; // @addr $7E5F5C
    function AddTrackNodeList: TXTrackNodeList; // @addr $7E5F80
    function GetActiveTrackNodeList: TXTrackNodeList; // @addr $7E5FA8
    procedure LoadFromBinStream(Stream: TStream); // @addr $7E5FB4
    procedure SaveToBinStream(Stream: TStream); // @addr $7E6010
    procedure LoadFromFile(FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  published
    property ActiveListIndex: Integer read SelectedIndex write SelectedIndex;
  end;

  TXDecalTrackNode = class(TXTrackNode) // @size $74
  public
    FDecal: TXDecal; // @offset $68
    FDecalInfo: TXDecalInfo; // @offset $6C
    Switched: Boolean; // @offset $70
    constructor Create; override; // @addr $7E6064 @slot $00
    destructor Destroy; override; // @addr $7E60A8 @slot $04
  published
    property Decal: TXDecal read FDecal write FDecal;
    property DecalInfo: TXDecalInfo read FDecalInfo write FDecalInfo;
    property SwitchedDecal: Boolean read Switched write Switched;
  end;

  TXDecalTrackNodeList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @addr $7E60D0
    function GetDecalTrackNode(Index: Integer): TXDecalTrackNode; // @addr $7E60FC
    function AddDecalTrackNode: TXDecalTrackNode; // @addr $7E6120
  end;

  TXRiverKeyPoint = class(TXDecalTrackNode) // @size $7C
  private
    FRiverDecalInfo: TXRiverDecalInfo; // @offset $74
    FStart: Boolean; // @offset $78
    FDelta: Boolean; // @offset $79
  public
    constructor Create; override; // @unbound
    destructor Destroy; override; // @unbound
    function GetNeighbourNode(Index: Integer): TXRiverKeyPoint; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property RiverDecalInfo: TXRiverDecalInfo read FRiverDecalInfo write FRiverDecalInfo;
    property Start: Boolean read FStart write FStart;
    property Delta: Boolean read FDelta write FDelta;
  end;

  TXRiverKeyPointsList = class(TXTrackNodeList) // @size $28
  public
    destructor Destroy; override; // @addr $7E6140
    function GetRiverKeyPoint(Index: Integer): TXRiverKeyPoint; // @unbound
    function AddRiverKeyPoint: TXRiverKeyPoint; // @unbound
    procedure LoadFromFile(FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;


implementation

uses SysUtils, XMath, XMisc, XGroup, XPath, XPathTypes, XWorld, OSWApplicationFileIO, XGameObject, XTrackPoint;

{ @routine $7E4634 TXTrackNode_Create }
constructor TXTrackNode.Create;
begin
  inherited Create;
  ID := -1;
  Name := '';
  Position := NullVector;
  Weight := 1;
  Kind := -1;
  LinkNames := TStringList.Create;
  Links := TList.Create;
  DirectionLimited := False;
  DirectionOrigin := NullVector;
  Direction := XVector;
  DirectionAngle := 180;
  Enabled := True;
  AdjustedPosition := NullVector;
  Cost := 3.4e38;
  Visited := False;
  Previous := nil;
end;
{ @end $7E4634 }

{ @routine $7E471C TXTrackNode_Destroy }
destructor TXTrackNode.Destroy;
begin
  LinkNames.Destroy;
  Links.Destroy;
  inherited Destroy;
end;
{ @end $7E471C }

{ @routine $7E4758 TXTrackNode_SetPosition }
procedure TXTrackNode.SetPosition(Value: TVector3f);
begin
  Position := Value;
  AdjustedPosition := Value;
end;
{ @end $7E4758 }

procedure TXTrackNode.LoadFromStruct(Node: TOSWParserStruct);
var
  Neighbours: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    GroupName := Node.ReadAsString('Group', GroupName);
    SetPosition(Node.ReadAsAffineVector('Position', Position, 3));
    Weight := Node.ReadAsSingle('DistFactor', Weight);
    Neighbours := Node.GetChild('NeighbourNodes');
    if Assigned(Neighbours) then
    begin
      LinkNames.Clear;
      for I := 0 to Neighbours.GetCount - 1 do
        LinkNames.Add(Neighbours.GetChildByIndex(I).ReadAsString('Name', ''));
    end;
  end;
end;

{ @routine $7E4794 TXTrackNode_LoadFromBinStream }
procedure TXTrackNode.LoadFromBinStream(Stream: TStream);
var I, LinkCount: Integer;
begin
  if Stream <> nil then
  begin
    Name := LoadStrStream(Stream);
    Stream.ReadBuffer(Position, SizeOf(Position));
    AdjustedPosition := Position;
    Stream.Read(Kind, SizeOf(Kind));
    Stream.Read(LinkCount, SizeOf(LinkCount));
    GroupName := LoadStrStream(Stream);
    Stream.Seek(12, soCurrent);
    for I := 0 to LinkCount - 1 do LinkNames.Add(LoadStrStream(Stream));
  end;
end;
{ @end $7E4794 }

procedure TXTrackNode.SaveToStruct(Node: TOSWParserStruct);
var
  Neighbours, Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    Node.WriteAsString('Group', GroupName);
    Node.WriteAsAffineVector('Position', Position, 3);
    Node.WriteAsSingle('DistFactor', Weight);
    Neighbours := Node.AddChild('NeighbourNodes');
    for I := 0 to LinkNames.Count - 1 do
    begin
      Child := Neighbours.AddChild('*');
      Child.WriteAsString('Name', LinkNames[I]);
    end;
  end;
end;

{ @routine $7E487C TXTrackNode_SaveToBinStream }
procedure TXTrackNode.SaveToBinStream(Stream: TStream);
var I, LinkCount: Integer;
begin
  if Stream <> nil then
  begin
    SaveStrStream(Stream, Name);
    Stream.WriteBuffer(Position, SizeOf(Position));
    Stream.Write(Kind, SizeOf(Kind));
    LinkCount := LinkNames.Count;
    Stream.Write(LinkCount, SizeOf(LinkCount));
    SaveStrStream(Stream, GroupName);
    FillStreamZeroBytes(Stream, 12);
    for I := 0 to LinkCount - 1 do SaveStrStream(Stream, LinkNames[I]);
  end;
end;
{ @end $7E487C }

{ @routine $7E4954 TXTrackNode_DeleteNeighbourNode }
procedure TXTrackNode.DeleteNeighbourNode(Node: TXTrackNode);
var I: Integer;
begin
  for I := Links.Count - 1 downto 0 do
    if Links[I] = Node then
    begin
      Links.Delete(I);
      if I < LinkNames.Count then LinkNames.Delete(I);
    end;
end;
{ @end $7E4954 }

{ @routine $7E4994 TXTrackNode_GetNeighbourNode }
function TXTrackNode.GetNeighbourNode(Index: Integer): TXTrackNode;
begin
  if (Index > -1) and (Index < Links.Count) then
    Result := TXTrackNode(Links[Index])
  else Result := nil;
end;
{ @end $7E4994 }

{ @routine $7E49BC TXTrackNodeList_Create }
constructor TXTrackNodeList.Create;
begin
  inherited Create;
  Path := TAffineVectorList.Create;
  PositionSpread := 0;
  PathCost := 0;
end;
{ @end $7E49BC }

{ @routine $7E4A0C TXTrackNodeList_Destroy }
destructor TXTrackNodeList.Destroy;
begin
  Path.Free;
  Clean;
  inherited Destroy;
end;
{ @end $7E4A0C }

{ @routine $7E4A40 TXTrackNodeList_GetTrackNode }
function TXTrackNodeList.GetTrackNode(Index: Integer): TXTrackNode;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXTrackNode(Get(Index))
  else Result := nil;
end;
{ @end $7E4A40 }

{ @routine $7E4A64 TXTrackNodeList_DeleteTrackNode }
procedure TXTrackNodeList.DeleteTrackNode(Index: Integer);
var
  I, J: Integer;
  TargetNode, CurrNode: TXTrackNode;
begin
  TargetNode := GetTrackNode(Index);
  if TargetNode = nil then Exit;
  for I := 0 to FCount - 1 do
  begin
    CurrNode := TXTrackNode(FList^[I]);
    for J := CurrNode.Links.Count - 1 downto 0 do
      if CurrNode.Links[J] = TargetNode then
      begin
        CurrNode.Links.Delete(J);
        if J < CurrNode.LinkNames.Count then CurrNode.LinkNames.Delete(J);
      end;
  end;
  DeleteAndFree(Index);
  DoCachingIndicies;
end;
{ @end $7E4A64 }

{ @routine $7E4AFC TXTrackNodeList_DoCachingIndicies }
procedure TXTrackNodeList.DoCachingIndicies;
var I: Integer;
begin
  for I := 0 to FCount - 1 do TXTrackNode(FList^[I]).ID := I;
end;
{ @end $7E4AFC }

{ @routine $7E4B18 TXTrackNodeList_AddTrackNode }
function TXTrackNodeList.AddTrackNode: TXTrackNode;
begin
  Result := TXTrackNode.Create;
  Add(Result);
  Result.Name := 'TrackNode' + IntToStr(FCount - 1);
  Result.ID := FCount - 1;
end;
{ @end $7E4B18 }

{ @routine $7E4BA4 TXTrackNodeList_AddTrackNodeAt }
function TXTrackNodeList.AddTrackNode(const GroupName: AnsiString; X, Y, Z: Single; Kind: Integer; ReuseExisting: Boolean): TXTrackNode; // @identity AddTrackNodeAt
var I: Integer;
begin
  if ReuseExisting then
    for I := 0 to FCount - 1 do
      if VectorDistance(GetTrackNode(I).Position, AffineVectorMake(X, Y, Z)) < 1e-6 then
      begin
        GetTrackNode(I).GroupName := GroupName;
        Result := GetTrackNode(I);
        Exit;
      end;
  Result := AddTrackNode;
  Result.SetPosition(AffineVectorMake(X, Y, Z));
  Result.Kind := Kind;
  Result.GroupName := GroupName;
end;
{ @end $7E4BA4 }

{ @routine $7E4C6C TXTrackNodeList_IndexOf }
function TXTrackNodeList.IndexOf(Node: TXTrackNode): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to FCount - 1 do
    if TXTrackNode(FList^[I]) = Node then
    begin
      Result := I;
      Exit;
    end;
end;
{ @end $7E4C6C }

{ @routine $7E4CA8 TXTrackNodeList_GetTrackNodeByName }
function TXTrackNodeList.GetTrackNodeByName(Value: AnsiString): TXTrackNode;
var I: Integer;
begin
  Result := nil;
  for I := 0 to FCount - 1 do
    if TXTrackNode(FList^[I]).Name = Value then
    begin
      Result := TXTrackNode(FList^[I]);
      Break;
    end;
end;
{ @end $7E4CA8 }

{ @routine $7E4D2C TXTrackNodeList_GetTrackNodeByPosition }
function TXTrackNodeList.GetTrackNodeByPosition(Position: TVector3f): TXTrackNode;
var I: Integer;
begin
  for I := 0 to FCount - 1 do
    if VectorEqualsEpsilon(Position, TXTrackNode(FList^[I]).Position) then
    begin
      Result := TXTrackNode(FList^[I]);
      Exit;
    end;
  Result := nil;
end;
{ @end $7E4D2C }

function TXTrackNodeList.GetIndexByName(Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FCount - 1 do
    if TXTrackNode(FList^[I]).Name = Name then
    begin
      Result := I;
      Exit;
    end;
end;

{ @routine $7E4D78 TXTrackNodeList_GetIndexByTrackNode }
function TXTrackNodeList.GetIndexByTrackNode(Node: TXTrackNode): Integer;
var I: Integer;
begin
  for I := 0 to FCount - 1 do
    if TXTrackNode(FList^[I]) = Node then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;
{ @end $7E4D78 }

procedure TXTrackNodeList.LoadFromStruct(Node: TOSWParserStruct);
var
  Nodes, Child: TOSWParserStruct;
  TrackNode: TXTrackNode;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  PositionSpread := Node.ReadAsSingle('Offset', PositionSpread);
  Nodes := Node.GetChild('TrackNodes');
  if Assigned(Nodes) then
    for I := 0 to Nodes.GetCount - 1 do
    begin
      Child := Nodes.GetChildByIndex(I);
      TrackNode := AddTrackNode;
      TrackNode.LoadFromStruct(Child);
    end;
end;

{ @routine $7E4DA8 TXTrackNodeList_LoadFromBinStream }
procedure TXTrackNodeList.LoadFromBinStream(Stream: TStream);
var
  I, NodeCount: Integer;
  Node: TXTrackNode;
begin
  if Stream = nil then Exit;
  Clean;
  Stream.Read(PositionSpread, SizeOf(PositionSpread));
  Stream.Read(NodeCount, SizeOf(NodeCount));
  Stream.Seek(16, soCurrent);
  if NodeCount > Capacity then
    Capacity := NodeCount;
  for I := 0 to NodeCount - 1 do
  begin
    Node := AddTrackNode;
    Node.LoadFromBinStream(Stream);
  end;
  FindNeighbourNodesByNames;
end;
{ @end $7E4DA8 }

procedure TXTrackNodeList.SaveToStruct(Node: TOSWParserStruct);
var
  Nodes, Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsSingle('Offset', PositionSpread);
    Nodes := Node.AddChild('TrackNodes');
    for I := 0 to FCount - 1 do
    begin
      Child := Nodes.AddChild('*');
      GetTrackNode(I).SaveToStruct(Child);
    end;
  end;
end;

{ @routine $7E4E0C TXTrackNodeList_SaveToBinStream }
procedure TXTrackNodeList.SaveToBinStream(Stream: TStream);
var I: Integer;
begin
  if Stream = nil then Exit;
  Stream.Write(PositionSpread, SizeOf(PositionSpread));
  Stream.Write(FCount, SizeOf(FCount));
  FillStreamZeroBytes(Stream, 16);
  for I := 0 to FCount - 1 do GetTrackNode(I).SaveToBinStream(Stream);
end;
{ @end $7E4E0C }

{ @routine $7E4E68 TXTrackNodeList_FindNeighbourNodesByNames }
procedure TXTrackNodeList.FindNeighbourNodesByNames;
type
  TNodeNameEntry = record
    Name: AnsiString;
    Order: Integer;
    Node: TXTrackNode;
  end;
var
  I, J: Integer;
  CurrNode, LinkedNode: TXTrackNode;
  Entries: array of TNodeNameEntry;

  function CompareEntry(const A, B: TNodeNameEntry): Integer;
  begin
    if A.Name < B.Name then Result := -1
    else if A.Name > B.Name then Result := 1
    else Result := A.Order - B.Order;
  end;

  procedure SortEntries(Lo, Hi: Integer);
  var
    L, R: Integer;
    Pivot, Temp: TNodeNameEntry;
  begin
    while Lo < Hi do
    begin
      L := Lo;
      R := Hi;
      Pivot := Entries[(Lo + Hi) shr 1];
      repeat
        while CompareEntry(Entries[L], Pivot) < 0 do Inc(L);
        while CompareEntry(Entries[R], Pivot) > 0 do Dec(R);
        if L <= R then
        begin
          if L <> R then
          begin
            Temp := Entries[L];
            Entries[L] := Entries[R];
            Entries[R] := Temp;
          end;
          Inc(L);
          Dec(R);
        end;
      until L > R;
      if (R - Lo) < (Hi - L) then
      begin
        if Lo < R then SortEntries(Lo, R);
        Lo := L;
      end
      else
      begin
        if L < Hi then SortEntries(L, Hi);
        Hi := R;
      end;
    end;
  end;

  function FindByNameFast(const TargetName: AnsiString): TXTrackNode;
  var
    Lo, Hi, Mid: Integer;
  begin
    Result := nil;
    Lo := 0;
    Hi := High(Entries);
    while Lo <= Hi do
    begin
      Mid := (Lo + Hi) shr 1;
      if Entries[Mid].Name < TargetName then
        Lo := Mid + 1
      else if Entries[Mid].Name > TargetName then
        Hi := Mid - 1
      else
      begin
        // Walk back to first occurrence to preserve exact GetTrackNodeByName semantics
        while (Mid > 0) and (Entries[Mid - 1].Name = TargetName) do
          Dec(Mid);
        Result := Entries[Mid].Node;
        Exit;
      end;
    end;
  end;

begin
  if FCount > 32 then
  begin
    SetLength(Entries, FCount);
    for I := 0 to FCount - 1 do
    begin
      CurrNode := TXTrackNode(FList^[I]);
      Entries[I].Name := CurrNode.Name;
      Entries[I].Order := I;
      Entries[I].Node := CurrNode;
    end;
    SortEntries(0, FCount - 1);
    for I := 0 to FCount - 1 do
    begin
      CurrNode := TXTrackNode(FList^[I]);
      CurrNode.Links.Clear;
      for J := 0 to CurrNode.LinkNames.Count - 1 do
      begin
        LinkedNode := FindByNameFast(CurrNode.LinkNames[J]);
        if LinkedNode <> nil then CurrNode.Links.Add(LinkedNode);
      end;
    end;
  end
  else
  begin
    for I := 0 to FCount - 1 do
    begin
      CurrNode := TXTrackNode(FList^[I]);
      CurrNode.Links.Clear;
      for J := 0 to CurrNode.LinkNames.Count - 1 do
      begin
        LinkedNode := GetTrackNodeByName(CurrNode.LinkNames[J]);
        if LinkedNode <> nil then CurrNode.Links.Add(LinkedNode);
      end;
    end;
  end;
  ReflectTrackNodeConnections;
end;
{ @end $7E4E68 }

{ @routine $7E4F34 TXTrackNodeList_ReflectTrackNodeConnections }
procedure TXTrackNodeList.ReflectTrackNodeConnections;
var
  I, J: Integer;
  CurrNode, OtherNode: TXTrackNode;
begin
  for I := 0 to FCount - 1 do
  begin
    CurrNode := TXTrackNode(FList^[I]);
    for J := 0 to CurrNode.Links.Count - 1 do
    begin
      OtherNode := TXTrackNode(CurrNode.Links[J]);
      if (OtherNode <> nil) and (OtherNode.Links.IndexOf(CurrNode) = -1) then
      begin
        OtherNode.LinkNames.Add(CurrNode.Name);
        OtherNode.Links.Add(CurrNode);
      end;
    end;
  end;
end;
{ @end $7E4F34 }

procedure TXTrackNodeList.DeleteRepeatingTrackNodes;
var
  I, J: Integer;
begin
  for I := FCount - 1 downto 0 do
    for J := FCount - 1 downto I + 1 do
      if VectorDistance2D(GetTrackNode(I).Position, GetTrackNode(J).Position) < 1e-6 then
        DeleteTrackNode(J);
end;

procedure TXTrackNodeList.MergeTrackNodes(MaxDistance: Single);
var
  I, J, K: Integer;
  Neighbour: TXTrackNode;
begin
  for I := Count - 1 downto 0 do
    for J := Count - 1 downto I + 1 do
      if VectorDistance2D(GetTrackNode(I).Position, GetTrackNode(J).Position) < MaxDistance then
      begin
        for K := 0 to GetTrackNode(J).LinkNames.Count - 1 do
          if (GetTrackNode(I) <> GetTrackNode(J).GetNeighbourNode(K)) and
             (GetTrackNode(I).LinkNames.IndexOf(GetTrackNode(J).LinkNames[K]) = -1) then
          begin
            Neighbour := GetTrackNode(J).GetNeighbourNode(K);
            GetTrackNode(I).LinkNames.Add(Neighbour.Name);
            GetTrackNode(I).Links.Add(Neighbour);
            Neighbour.Links.Add(GetTrackNode(I));
            Neighbour.LinkNames.Add(GetTrackNode(I).Name);
          end;
        DeleteTrackNode(J);
      end;
end;

{ @routine $7E4FF8 TXTrackNodeList_BreakConnectionsByTrackNodes }
procedure TXTrackNodeList.BreakConnectionsByTrackNodes(MaxDistance: Single);
var
  I, J, K: Integer;
  CurrentNode, NextNode, Candidate: TXTrackNode;
  Changed: Boolean;
  Projection: TVector3f;
begin
  CurrentNode := nil;
  for I := 0 to FCount - 1 do
  begin
    GetTrackNode(I).Visited := False;
    if GetTrackNode(I).Kind = 1 then CurrentNode := GetTrackNode(I);
  end;
  while CurrentNode <> nil do
  begin
    Changed := False;
    for J := CurrentNode.Links.Count - 1 downto 0 do
      if TXTrackNode(CurrentNode.Links[J]).Kind = 1 then
      begin
        NextNode := CurrentNode.GetNeighbourNode(J);
        for K := FCount - 1 downto 0 do
          if GetTrackNode(K).Kind = 1 then
          begin
            Candidate := GetTrackNode(K);
            if (Candidate = CurrentNode) or (Candidate = NextNode) then Continue;
            Projection := ProjectPointOnLine(Candidate.Position, CurrentNode.Position,
              VectorDirection(CurrentNode.Position, NextNode.Position));
            if VectorDistance(Projection, Candidate.Position) > MaxDistance then Continue;
            if VectorDotProduct(VectorDirection(Projection, CurrentNode.Position),
              VectorDirection(Projection, NextNode.Position)) > 0 then Continue;
            if VectorAngleCosine(VectorSubtract(CurrentNode.Position, Candidate.Position),
              VectorSubtract(NextNode.Position, Candidate.Position)) > 0 then Continue;
            CurrentNode.DeleteNeighbourNode(NextNode);
            AddConnection(CurrentNode, Candidate);
            AddConnection(Candidate, NextNode);
            Changed := True;
            CurrentNode.Visited := False;
            NextNode.Visited := False;
            Candidate.Visited := False;
            Break;
          end;
        if Changed then Break;
      end;
    if not Changed then CurrentNode.Visited := True;
    CurrentNode := nil;
    for I := 0 to FCount - 1 do
      if not GetTrackNode(I).Visited and (GetTrackNode(I).Kind = 1) then
      begin
        CurrentNode := GetTrackNode(I);
        Break;
      end;
  end;
end;
{ @end $7E4FF8 }

{ @routine $7E5220 TXTrackNodeList_ClearByGroup }
procedure TXTrackNodeList.ClearByGroup(const GroupName: AnsiString);
var Node: TXTrackNode; I: Integer;
begin
  if GroupName = '' then Clean
  else
    for I := FCount - 1 downto 0 do
    begin
      Node := GetTrackNode(I);
      if SameText(Node.GroupName, GroupName) then DeleteTrackNode(I);
    end;
end;
{ @end $7E5220 }

{ @routine $7E526C TXTrackNodeList_TrackNodesDist }
function TXTrackNodeList.TrackNodesDist(First, Second: TXTrackNode): Single;
begin
  Result := Sqrt(Sqr(First.Position[0] - Second.Position[0]) +
    Sqr(First.Position[2] - Second.Position[2])) * Second.Weight;
end;
{ @end $7E526C }

{ @routine $7E52A4 TXTrackNodeList_GetTrackNodePath }
function TXTrackNodeList.GetTrackNodePath(StartIndex, EndIndex: Integer; ClearPath: Boolean): Boolean;
var
  Start, Finish, Node, CurrNode, NextNode: TXTrackNode;
  CurrentIndex, I, OldCount, NewCount, MinDedup: Integer;
  ContinueSearch: Boolean;
  StepCost, NewCost, CurrCost: Single;
begin
  Result := False;
  if (StartIndex < 0) or (StartIndex >= FCount) or (EndIndex < 0) or (EndIndex >= FCount) then Exit;
  Start := TXTrackNode(FList^[StartIndex]);
  Finish := TXTrackNode(FList^[EndIndex]);
  if ClearPath then Path.Clear;
  if StartIndex = EndIndex then
  begin
    Path.Add(Start.AdjustedPosition);
    PathCost := 0;
    Result := True;
    Exit;
  end;
  for I := 0 to FCount - 1 do
  begin
    Node := TXTrackNode(FList^[I]);
    Node.Cost := 3.4e38;
    Node.Visited := False;
    Node.Previous := nil;
  end;
  Start.Cost := 0;
  CurrentIndex := StartIndex;
  ContinueSearch := True;
  while ContinueSearch do
  begin
    CurrNode := TXTrackNode(FList^[CurrentIndex]);
    CurrCost := CurrNode.Cost;
    for I := 0 to CurrNode.Links.Count - 1 do
    begin
      NextNode := TXTrackNode(CurrNode.Links[I]);
      if (NextNode = Finish) or NextNode.Enabled then
        if not NextNode.Visited then
        begin
          StepCost := TrackNodesDist(CurrNode, NextNode);
          NewCost := CurrCost + StepCost;
          if (NewCost < NextNode.Cost) or
            ((NewCost = NextNode.Cost) and
             (NextNode.Previous <> nil) and
             (NextNode.Previous.Weight < CurrNode.Weight)) then
          begin
            NextNode.Cost := NewCost;
            NextNode.Previous := CurrNode;
          end;
        end;
    end;
    CurrNode.Visited := True;
    StepCost := 3.4e38;
    CurrentIndex := -1;
    for I := 0 to FCount - 1 do
    begin
      Node := TXTrackNode(FList^[I]);
      if ((Node = Finish) or Node.Enabled) and (not Node.Visited) and (Node.Cost < StepCost) then
      begin
        CurrentIndex := I;
        StepCost := Node.Cost;
      end;
    end;
    ContinueSearch := CurrentIndex > -1;
    if Finish.Visited then ContinueSearch := False;
  end;
  if Finish.Visited then
  begin
    OldCount := Path.Count;
    Node := Finish;
    while (Node <> nil) and (Node <> Start) do
    begin
      Path.Add(Node.AdjustedPosition);
      Node := Node.Previous;
    end;
    if Node <> nil then
      Path.Add(Node.AdjustedPosition);
    MinDedup := OldCount;
    if MinDedup < 1 then MinDedup := 1;
    for I := Path.Count - 1 downto MinDedup do
      if VectorDistance2D(Path[I], Path[I - 1]) < 1e-6 then Path.Delete(I);
    NewCount := Path.Count;
    for I := OldCount to OldCount + (NewCount - OldCount - 1) div 2 do
      Path.Exchange(I, NewCount - (I - OldCount) - 1);
    Result := True;
    PathCost := Finish.Cost;
  end
  else
  begin
    Result := False;
    PathCost := 0;
  end;
end;
{ @end $7E52A4 }

{ @routine $7E56BC TXTrackNodeList_GetTrackNodePathByNodes }
function TXTrackNodeList.GetTrackNodePath(Start, Finish: TXTrackNode; ClearPath: Boolean): Boolean; // @identity GetTrackNodePathByNodes
var StartIndex, EndIndex: Integer;
begin
  StartIndex := IndexOf(Start);
  EndIndex := IndexOf(Finish);
  if (StartIndex > -1) and (EndIndex > -1) then
    Result := GetTrackNodePath(StartIndex, EndIndex, ClearPath)
  else Result := False;
end;
{ @end $7E56BC }

function TXTrackNodeList.GetTrackNodePath(const StartName, EndName: AnsiString; ClearPath: Boolean): Boolean;
var
  StartIndex, EndIndex: Integer;
begin
  StartIndex := GetIndexByName(StartName);
  EndIndex := GetIndexByName(EndName);
  if (StartIndex > -1) and (EndIndex > -1) then
    Result := GetTrackNodePath(StartIndex, EndIndex, ClearPath)
  else
    Result := False;
end;

{ @routine $7E56FC TXTrackNodeList_PathExist }
function TXTrackNodeList.PathExist(Start, Finish: TXTrackNode): Boolean;
var I: Integer; Node: TXTrackNode;
begin
  if Start = Finish then
  begin
    Result := True;
    Exit;
  end;
  if (Start = nil) or (Finish = nil) then
  begin
    Result := False;
    Exit;
  end;
  GetIndexByTrackNode(Start);
  GetIndexByTrackNode(Finish);
  for I := 0 to FCount - 1 do
  begin
    GetTrackNode(I).Cost := -1;
    GetTrackNode(I).Visited := False;
  end;
  Start.Cost := 1;
  Node := Start;
  while (Finish.Cost < 0) and (Node <> nil) do
  begin
    for I := 0 to Node.Links.Count - 1 do
      TXTrackNode(Node.Links[I]).Cost := 1;
    Node.Visited := True;
    Node := nil;
    for I := 0 to FCount - 1 do
      if (GetTrackNode(I).Cost > 0) and not GetTrackNode(I).Visited then
      begin
        Node := GetTrackNode(I);
        Break;
      end;
  end;
  Result := Finish.Cost > 0;
end;
{ @end $7E56FC }

function TXTrackNodeList.GetNormalPathBetweenTrackNodes(StartIndex, EndIndex: Integer; Group: TObject; Points: TAffineVectorList): Boolean;
var
  Search: TXPath;
begin
  Result := False;
  Search := TXGroup(Group).FCollisionInterface.Path;
  Search.FStartPoint := TXWorld(TXGroup(Group).FCollisionInterface.World).PositionToWorld(GetTrackNode(StartIndex).AdjustedPosition);
  Search.FEndPoint := TXWorld(TXGroup(Group).FCollisionInterface.World).PositionToWorld(GetTrackNode(EndIndex).AdjustedPosition);
  Result := Search.GetPath;
  if Result then
  begin
    Search.BuildPathTrack(Points);
    MakeTrace(Group, Points);
  end;
end;

{ @routine $7E580C TXTrackNodeList_GetSimplePointsPath }
function TXTrackNodeList.GetSimplePointsPath(const StartPosition, EndPosition: TVector3f; AddEndPosition: Boolean; StartKind, EndKind: Integer): Boolean;
var Start, Finish: TXTrackNode;
begin
  Start := GetNearestTrackNode(StartPosition[0], StartPosition[2], StartKind);
  Finish := GetNearestTrackNode(EndPosition[0], EndPosition[2], EndKind);
  if Start = Finish then Result := False
  else
  begin
    Result := GetTrackNodePath(Start, Finish, True);
    if Result then
    begin
      if AddEndPosition then Path.Add(EndPosition);
      DeleteWrongTrackPoints(StartPosition);
    end;
  end;
end;
{ @end $7E580C }

{ @routine $7E5890 TXTrackNodeList_GetNearestTrackNode }
function TXTrackNodeList.GetNearestTrackNode(X, Z: Single; Kind: Integer): TXTrackNode;
var
  I: Integer;
  Node: TXTrackNode;
  Distance, BestDistance: Single;
begin
  BestDistance := 3.4e38;
  Result := nil;
  for I := 0 to FCount - 1 do
  begin
    Node := TXTrackNode(FList^[I]);
    if (Kind = -1) or (Node.Kind = Kind) then
      if IsPositionInTrackNodeArea(X, Z, Node) then
      begin
        Distance := Sqr(Node.Position[0] - X) + Sqr(Node.Position[2] - Z);
        if Distance < BestDistance then
        begin
          BestDistance := Distance;
          Result := Node;
        end;
      end;
  end;
end;
{ @end $7E5890 }

{ @routine $7E594C TXTrackNodeList_OffsetTrackNodePositions }
procedure TXTrackNodeList.OffsetTrackNodePositions;
var I: Integer; Offset: TVector3f;
begin
  for I := 0 to FCount - 1 do
  begin
    Offset := AffineVectorMake(Random * PositionSpread, 0, 0);
    RotateVectorAroundY(Offset, Random * 2 * Pi);
    GetTrackNode(I).AdjustedPosition := VectorAdd(GetTrackNode(I).Position, Offset);
  end;
end;
{ @end $7E594C }

{ @routine $7E59F0 TXTrackNodeList_MakeTrace }
procedure TXTrackNodeList.MakeTrace(Group: TObject; Points: TAffineVectorList);
var
  I, J: Integer;
  Step: Single;
  LastPoint, Direction: TAffineVector;
begin
  I := 0;
  Step := 0.001;
  while I < Points.Count - 1 do
  begin
    J := I + 2;
    while J < Points.Count do
    begin
      Direction := VectorSubtract(Points.Data^[J], Points.Data^[I]);
      LastPoint := TXGroup(Group).TestLine(Points.Data^[I], Direction,
        VectorDistance(Points.Data^[I], Points.Data^[J]), Step);
      if VectorDistance2(LastPoint, Points.Data^[J]) < Step then
        Points.Delete(J - 1)
      else
        Break;
    end;
    Inc(I);
  end;
end;
{ @end $7E59F0 }

{ @routine $7E5AA4 TXTrackNodeList_GetPointsGroupPath }
function TXTrackNodeList.GetPointsGroupPath(Group: TObject; StartPosition, EndPosition: TAffineVector): Boolean;
var
  StartNode, EndNode: TXTrackNode;
  Points: TAffineVectorList;
  Search: TXPath;
begin
  if Group is TXGroup then
  begin
    StartNode := GetNearestTrackNode(StartPosition[0], StartPosition[2], -1);
    EndNode := GetNearestTrackNode(EndPosition[0], EndPosition[2], -1);
    if (StartNode = nil) or (EndNode = nil) then
    begin
      Result := False;
      Exit;
    end;
    OffsetTrackNodePositions;
    Points := TAffineVectorList.Create;
    Search := TXGroup(Group).FCollisionInterface.Path;
    Search.FStartPoint := TPathPoint(TXWorld(TXGroup(Group).FCollisionInterface.World).PositionToWorld(StartPosition));
    Search.FEndPoint := TPathPoint(TXWorld(TXGroup(Group).FCollisionInterface.World).PositionToWorld(StartNode.AdjustedPosition));
    Search.GetPath;
    Search.BuildPathTrack(Points);
    MakeTrace(Group, Points);
    if Points.Count > 0 then Points.Delete(Points.Count - 1);
    Path.Clear;
    Path.Assign(Points);
    Result := GetTrackNodePath(StartNode, EndNode, False);
    if Result then
    begin
      Search.FStartPoint := TPathPoint(TXWorld(TXGroup(Group).FCollisionInterface.World).PositionToWorld(EndNode.AdjustedPosition));
      Search.FEndPoint := TPathPoint(TXWorld(TXGroup(Group).FCollisionInterface.World).PositionToWorld(EndPosition));
      Search.GetPath;
      Search.BuildPathTrack(Points);
      MakeTrace(Group, Points);
      if Points.Count > 0 then Points.Delete(0);
      Path.Add(Points);
    end
    else Path.Clear;
    Points.Destroy;
  end
  else Result := False;
end;
{ @end $7E5AA4 }

function TXTrackNodeList.GetPointsPath(StartPosition, EndPosition: TVector3f): Boolean;
begin
  // The shipped overload leaves its result unset.
  Result := False;
end;

procedure TXTrackNodeList.CopyTrackPointsToGameObject(Obj: TObject; ClearPoints: Boolean);
var
  Track: TXTrackPoint;
  I: Integer;
begin
  if Obj is TXGameObject then
  begin
    Track := TXGameObject(Obj).FMoveData;
    if ClearPoints then Track.ClearPoints;
    for I := 0 to Path.Count - 1 do
      Track.AddPoint(Path.Get(I));
  end;
end;

{ @routine $7E5C58 TXTrackNodeList_AddConnection }
procedure TXTrackNodeList.AddConnection(First, Second: TXTrackNode);
begin
  if (First <> nil) and (Second <> nil) then
  begin
    if First.Links.IndexOf(Second) = -1 then
    begin
      First.Links.Add(Second);
      First.LinkNames.Add(Second.Name);
    end;
    if Second.Links.IndexOf(First) = -1 then
    begin
      Second.Links.Add(First);
      Second.LinkNames.Add(First.Name);
    end;
  end;
end;
{ @end $7E5C58 }

{ @routine $7E5CB0 TXTrackNodeList_AddOneSideConnection }
procedure TXTrackNodeList.AddOneSideConnection(First, Second: TXTrackNode);
begin
  if (First <> nil) and (Second <> nil) then
    if First.Links.IndexOf(Second) = -1 then
    begin
      First.Links.Add(Second);
      First.LinkNames.Add(Second.Name);
    end;
end;
{ @end $7E5CB0 }

{ @routine $7E5CE4 TXTrackNodeList_GetLayerTrackNodesCount }
function TXTrackNodeList.GetLayerTrackNodesCount(Kind: Integer): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to FCount - 1 do
    if GetTrackNode(I).Kind = Kind then Inc(Result);
end;
{ @end $7E5CE4 }

{ @routine $7E5D1C TXTrackNodeList_GetTrackNodeByLayerByIndex }
function TXTrackNodeList.GetTrackNodeByLayerByIndex(Kind, Index: Integer): TXTrackNode;
var I, N: Integer;
begin
  Result := nil;
  N := -1;
  for I := 0 to FCount - 1 do
    if GetTrackNode(I).Kind = Kind then
    begin
      Inc(N);
      if N = Index then
      begin
        Result := GetTrackNode(I);
        Break;
      end;
    end;
end;
{ @end $7E5D1C }

{ @routine $7E5D78 TXTrackNodeList_DeleteWrongTrackPoints }
procedure TXTrackNodeList.DeleteWrongTrackPoints(const Position: TVector3f);
var FromPosition, AlongPath: TVector3f;
begin
  while Path.Count > 1 do
  begin
    FromPosition := VectorSubtract(Path[0], Position);
    AlongPath := VectorSubtract(Path[1], Path[0]);
    FromPosition[1] := 0;
    AlongPath[1] := 0;
    if VectorAngleCosine(FromPosition, AlongPath) < -0.8 then Path.Delete(0)
    else Break;
  end;
end;
{ @end $7E5D78 }

{ @routine $7E5E24 TXTrackNodeList_GetTrackNodesCountByGroup }
function TXTrackNodeList.GetTrackNodesCountByGroup(const GroupName: AnsiString): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to FCount - 1 do
    if GetTrackNode(I).GroupName = GroupName then Inc(Result);
end;
{ @end $7E5E24 }

{ @routine $7E5E64 TXTrackNodeList_IsPositionInTrackNodeArea }
function TXTrackNodeList.IsPositionInTrackNodeArea(X, Z: Single; Node: TXTrackNode): Boolean;
var ToPoint, Origin: TVector3f;
begin
  if not Node.DirectionLimited then Result := True
  else
  begin
    ToPoint := AffineVectorMake(X, 0, Z);
    Origin := Node.DirectionOrigin;
    Origin[1] := 0;
    ToPoint := VectorSubtract(ToPoint, Origin);
    if VectorAngleCosine(ToPoint, Node.Direction) > Cos(DegToRad(Node.DirectionAngle)) then Result := True
    else Result := False;
  end;
end;
{ @end $7E5E64 }

{ @routine $7E5EF4 TXTrackNodeSet_Create }
constructor TXTrackNodeSet.Create;
begin
  inherited Create;
  SelectedIndex := -1;
end;
{ @end $7E5EF4 }

{ @routine $7E5F30 TXTrackNodeSet_Destroy }
destructor TXTrackNodeSet.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $7E5F30 }

{ @routine $7E5F5C TXTrackNodeSet_GetTrackNodeList }
function TXTrackNodeSet.GetTrackNodeList(Index: Integer): TXTrackNodeList;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXTrackNodeList(Get(Index))
  else Result := nil;
end;
{ @end $7E5F5C }

{ @routine $7E5F80 TXTrackNodeSet_AddTrackNodeList }
function TXTrackNodeSet.AddTrackNodeList: TXTrackNodeList;
begin
  Result := TXTrackNodeList.Create;
  Add(Result);
  SelectedIndex := FCount - 1;
end;
{ @end $7E5F80 }

{ @routine $7E5FA8 TXTrackNodeSet_GetActiveTrackNodeList }
function TXTrackNodeSet.GetActiveTrackNodeList: TXTrackNodeList;
begin
  Result := GetTrackNodeList(SelectedIndex);
end;
{ @end $7E5FA8 }

procedure TXTrackNodeSet.LoadFromFile(FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXTrackNodeSet.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section, Lists, Node: TOSWParserStruct;
  List: TXTrackNodeList;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  CleanFree;
  Section := Parser.GetSection(0);
  if Assigned(Section) then
  begin
    Lists := Section.GetChild('TrackNodeSet');
    if Assigned(Lists) then
    begin
      for I := 0 to Lists.GetCount - 1 do
      begin
        Node := Lists.GetChildByIndex(I);
        List := AddTrackNodeList;
        List.LoadFromStruct(Node);
      end;
      SelectedIndex := Lists.ReadAsInteger('ActiveListIndex', SelectedIndex);
    end;
  end;
  Parser.Free;
end;

{ @routine $7E5FB4 TXTrackNodeSet_LoadFromBinStream }
procedure TXTrackNodeSet.LoadFromBinStream(Stream: TStream);
var
  I, ListCount: Integer;
  Nodes: TXTrackNodeList;
begin
  if Stream = nil then Exit;
  Clean;
  Stream.Read(ListCount, SizeOf(ListCount));
  for I := 0 to ListCount - 1 do
  begin
    Nodes := AddTrackNodeList;
    Nodes.LoadFromBinStream(Stream);
  end;
  Stream.Read(SelectedIndex, SizeOf(SelectedIndex));
end;
{ @end $7E5FB4 }

procedure TXTrackNodeSet.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXTrackNodeSet.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Lists, Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Lists := Parser.AddSection(nil, '', '', '');
  for I := 0 to FCount - 1 do
  begin
    Node := Lists.AddChild('*');
    GetTrackNodeList(I).SaveToStruct(Node);
  end;
  Lists.WriteAsInteger('ActiveListIndex', SelectedIndex);
  // The shipped writer frees this tree without serializing it to Stream.
  Parser.Free;
end;

{ @routine $7E6010 TXTrackNodeSet_SaveToBinStream }
procedure TXTrackNodeSet.SaveToBinStream(Stream: TStream);
var I: Integer;
begin
  if Stream = nil then Exit;
  Stream.Write(FCount, SizeOf(FCount));
  for I := 0 to FCount - 1 do GetTrackNodeList(I).SaveToBinStream(Stream);
  Stream.Write(SelectedIndex, SizeOf(SelectedIndex));
end;
{ @end $7E6010 }

{ @routine $7E6064 TXDecalTrackNode_Create }
constructor TXDecalTrackNode.Create;
begin
  inherited Create;
  Decal := nil;
  DecalInfo := nil;
  Switched := False;
end;
{ @end $7E6064 }

{ @routine $7E60A8 TXDecalTrackNode_Destroy }
destructor TXDecalTrackNode.Destroy;
begin
  inherited Destroy;
end;
{ @end $7E60A8 }

{ @routine $7E60D0 TXDecalTrackNodeList_Destroy }
destructor TXDecalTrackNodeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $7E60D0 }

{ @routine $7E60FC TXDecalTrackNodeList_GetDecalTrackNode }
function TXDecalTrackNodeList.GetDecalTrackNode(Index: Integer): TXDecalTrackNode;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXDecalTrackNode(Get(Index))
  else Result := nil;
end;
{ @end $7E60FC }

{ @routine $7E6120 TXDecalTrackNodeList_AddDecalTrackNode }
function TXDecalTrackNodeList.AddDecalTrackNode: TXDecalTrackNode;
begin
  Result := TXDecalTrackNode.Create;
  Add(Result);
end;
{ @end $7E6120 }

constructor TXRiverKeyPoint.Create;
begin
  inherited Create;
  Start := False;
  Delta := False;
  RiverDecalInfo := nil;
end;

destructor TXRiverKeyPoint.Destroy;
begin
  inherited Destroy;
end;

function TXRiverKeyPoint.GetNeighbourNode(Index: Integer): TXRiverKeyPoint;
begin
  Result := TXRiverKeyPoint(inherited GetNeighbourNode(Index));
end;

procedure TXRiverKeyPoint.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  inherited LoadFromStruct(Node);
  Start := Node.ReadAsBoolean('Start', False);
  Delta := Node.ReadAsBoolean('Delta', False);
end;

procedure TXRiverKeyPoint.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  inherited SaveToStruct(Node);
  Node.WriteAsBoolean('Start', Start);
  Node.WriteAsBoolean('Delta', Delta);
end;

{ @routine $7E6140 TXRiverKeyPointsList_Destroy }
destructor TXRiverKeyPointsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $7E6140 }

function TXRiverKeyPointsList.GetRiverKeyPoint(Index: Integer): TXRiverKeyPoint;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXRiverKeyPoint(GetTrackNode(Index))
  else Result := nil;
end;

function TXRiverKeyPointsList.AddRiverKeyPoint: TXRiverKeyPoint;
begin
  Result := TXRiverKeyPoint.Create;
  Add(Result);
  Result.Name := 'KeyPoint' + IntToStr(Count - 1);
end;

procedure TXRiverKeyPointsList.LoadFromFile(FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXRiverKeyPointsList.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Points, Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Clean;
  Points := Parser.GetSection(0);
  Points := Points.GetChild('RiverKeyPoints');
  if Assigned(Points) then
    for I := 0 to Points.GetCount - 1 do
    begin
      Node := Points.GetChildByIndex(I);
      AddRiverKeyPoint.LoadFromStruct(Node);
    end;
  Parser.Free;
  FindNeighbourNodesByNames;
end;

procedure TXRiverKeyPointsList.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXRiverKeyPointsList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Points, Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Points := Parser.AddSection(nil, '', '', '');
  Points := Points.AddChild('RiverKeyPoints');
  for I := 0 to FCount - 1 do
  begin
    Node := Points.AddChild('*');
    GetRiverKeyPoint(I).SaveToStruct(Node);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

// @unit-initialization $7E619C
// @unit-finalization $7E616C
initialization
end.
