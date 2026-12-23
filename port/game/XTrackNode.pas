unit XTrackNode;
{$I oc3.inc}

{ Track nodes (native unit XTrackNode): the way-point graph used by groups for long paths over the map (Dijkstra
  search over node neighbours, the result written to the list's TrackPoints), decal track nodes and river key
  points. Ported from this repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe.

  TXTrackNode (VMT 0x7E4184, InstanceSize $68, parent TObject, no RTTI): field names are invented from their use.
  Quirk kept: its destructor 0x7E471C is a NEW virtual slot (VMT +4), not an override of TObject.Destroy, so Free
  (used by the node lists) runs TObject.Destroy and the two owned lists are never freed. TXDecalTrackNode overrides
  that new slot.

  Stream format (saves / maps), kept byte for byte:
    node: name (ReadNativeString), position (12), tag (4), link count (4), category (string), 12 zero bytes,
          link names (strings).
    node list: offset (Single, 4), node count (4), 16 zero bytes, nodes.
    node set: list count (4), lists, active list index (4).

  Routine names without a native name are Sub_<VA8>; comments give the meaning. }

interface

uses
  Classes, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists;

type
  TXTrackNode = class(TObject)
  public
    FIndex: Integer;                     { 04 }
    FName: AnsiString;                   { 08 }
    FCategory: AnsiString;               { 0C }
    FPosition: TAffineVector;            { 10 }
    FCostMultiplier: Single;             { 1C }
    FTag: Integer;                       { 20 }
    FLinkNames: TStringList;             { 24 }
    FNeighbours: TList;                  { 28 }
    FConeEnabled: Boolean;               { 2C }
    FConeCenter: TAffineVector;          { 30 }
    FConeDirection: TAffineVector;       { 3C }
    FConeAngle: Single;                  { 48 }
    FEnabled: Boolean;                   { 4C }
    FOriginalPosition: TAffineVector;    { 50 }
    FPathDistance: Single;               { 5C }
    FVisited: Boolean;                   { 60 }
    FPrevious: TXTrackNode;              { 64 }
    constructor Create; virtual;                       { VMT +0 }
    destructor Destroy; reintroduce; virtual;          { VMT +4: new slot (native quirk) }
    procedure Sub_007E4758(Value: TAffineVector);      { set Position and OriginalPosition }
    procedure Sub_007E4794(Stream: TStream);           { load }
    procedure Sub_007E487C(Stream: TStream);           { save }
    procedure Sub_007E4954(Node: TXTrackNode);         { remove neighbour (and its link name) }
    function Sub_007E4994(Index: Integer): TXTrackNode; { neighbour or nil }
  end;

  TXDecalTrackNode = class(TXTrackNode)
  public
    F68: Integer;                        { 68 }
    F6C: Integer;                        { 6C }
    F70: Boolean;                        { 70 }
    constructor Create; override;
    destructor Destroy; override;
  end;

  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. }
  TXDecalTrackNodeList = class(TPersistentObjectList)
  public
    destructor Destroy; override;
    function Sub_007E60FC(Index: Integer): TXDecalTrackNode;  { item or nil }
    function Sub_007E6120: TXDecalTrackNode;                  { add a new node }
  end;

  { Eighth route (class-metadata-witness-8): own fields and published properties from the RTTI (PropInfo field
    accessors; property types declared by the class witness routes). }
  TXTrackNodeList = class(TPersistentObjectList)
  private
    FTrackPoints: TAffineVectorList;     { 1C }
    FOffset: Single;                     { 20 }
    FPathLength: Single;                 { 24 }
  public
    constructor Create; override;
    destructor Destroy; override;
    function Sub_007E4A40(Index: Integer): TXTrackNode;       { item or nil }
    procedure Sub_007E4A64(Index: Integer);                   { remove node (unlink, free, reindex) }
    procedure Sub_007E4AFC;                                   { reindex }
    function Sub_007E4B18: TXTrackNode;                       { add a new node 'TrackNode<n>' }
    function Sub_007E4BA4(const Category: AnsiString; Tag: Integer; X, Y, Z: Single;
      Merge: Boolean): TXTrackNode;                           { add node at position (or merge) }
    function Sub_007E4C6C(Node: TXTrackNode): Integer;        { index of node }
    function Sub_007E4CA8(Name: AnsiString): TXTrackNode;     { node by name }
    function Sub_007E4D2C(Position: TAffineVector): TXTrackNode; { node by position }
    function Sub_007E4D78(Node: TXTrackNode): Integer;        { index of node }
    procedure Sub_007E4DA8(Stream: TStream);                  { load }
    procedure Sub_007E4E0C(Stream: TStream);                  { save }
    procedure Sub_007E4E68;                                   { build neighbours from link names }
    procedure Sub_007E4F34;                                   { make links bidirectional }
    procedure Sub_007E4FF8(Dist: Single);                     { insert tag-1 nodes into nearby tag-1 links }
    procedure Sub_007E5220(const Category: AnsiString);       { remove category (all when empty) }
    function Sub_007E526C(First, Last: TXTrackNode): Single;  { edge cost }
    function Sub_007E52A4(First, Last: Integer; ClearPoints: Boolean): Boolean; { find path (Dijkstra) }
    function Sub_007E56BC(First, Last: TXTrackNode; ClearPoints: Boolean): Boolean; { path between nodes }
    function Sub_007E56FC(First, Last: TXTrackNode): Boolean; { reachable }
    function Sub_007E580C(const First, Last: TAffineVector; Append: Boolean;
      FirstTag, LastTag: Integer): Boolean;                   { path for points }
    function Sub_007E5890(Tag: Integer; X, Z: Single): TXTrackNode; { nearest node }
    procedure Sub_007E594C;                                   { randomize original positions }
    procedure Sub_007E59F0(AGroup: TObject; AList: TAffineVectorList); { drop points walkable directly }
    function Sub_007E5AA4(AGroup: TObject; P1, P2: TAffineVector): Boolean; { group path P1 -> nodes -> P2 }
    procedure Sub_007E5C58(First, Last: TXTrackNode);         { connect both ways }
    procedure Sub_007E5CB0(First, Last: TXTrackNode);         { connect one way }
    function Sub_007E5CE4(Tag: Integer): Integer;             { count by tag }
    function Sub_007E5D1C(Tag, Index: Integer): TXTrackNode;  { Index-th node with tag }
    procedure Sub_007E5D78(const First: TAffineVector);       { trim the path start }
    function Sub_007E5E24(const Category: AnsiString): Integer; { count by category }
    function Sub_007E5E64(Node: TXTrackNode; X, Z: Single): Boolean; { point inside the node cone }
  published
    property TrackPoints: TAffineVectorList read FTrackPoints write FTrackPoints;
    property Offset: Single read FOffset write FOffset;
    property PathLength: Single read FPathLength write FPathLength;
  end;

  { Eighth route (class-metadata-witness-8): own field and published property from the RTTI. }
  TXTrackNodeSet = class(TPersistentObjectList)
  private
    FActiveListIndex: Integer;           { 1C }
  public
    constructor Create; override;
    destructor Destroy; override;
    function Sub_007E5F5C(Index: Integer): TXTrackNodeList;   { list or nil }
    function Sub_007E5F80: TXTrackNodeList;                   { add a list and make it active }
    function Sub_007E5FA8: TXTrackNodeList;                   { active list }
    procedure Sub_007E5FB4(Stream: TStream);                  { load }
    procedure Sub_007E6010(Stream: TStream);                  { save }
  published
    property ActiveListIndex: Integer read FActiveListIndex write FActiveListIndex;
  end;

  { Eighth route: a track node list that adds no fields (InstanceSize of TXTrackNodeList in the game image). }
  TXRiverKeyPointsList = class(TXTrackNodeList)
  public
    destructor Destroy; override;
  end;

implementation

uses
  D7Compare, SysUtils, OC3Random, OSWGeometry, XMath, ValueReader, OSWApplicationFileIO, XGroup, XWorld, XPath,
  XCollisionMask;

const
  { OSWGeometry typed constants (native $008F4A98 NullVector, $008F4A68 XVector) }
  cNullVector: TAffineVector = (0, 0, 0);
  cXVector: TAffineVector = (1, 0, 0);

{ TXTrackNode }

constructor TXTrackNode.Create;
begin
  inherited Create;
  FIndex := -1;
  FName := '';
  FPosition := cNullVector;
  FCostMultiplier := 1.0;
  FTag := -1;
  FLinkNames := TStringList.Create;
  FNeighbours := TList.Create;
  FConeEnabled := False;
  FConeCenter := cNullVector;
  FConeDirection := cXVector;
  FConeAngle := 180.0;
  FEnabled := True;
  FOriginalPosition := cNullVector;
  FPathDistance := 3.4E38;
  FVisited := False;
  FPrevious := nil;
end;

destructor TXTrackNode.Destroy;
begin
  FLinkNames.Destroy;
  FNeighbours.Destroy;
  inherited Destroy;
end;

procedure TXTrackNode.Sub_007E4758(Value: TAffineVector);
begin
  FPosition := Value;
  FOriginalPosition := Value;
end;

procedure TXTrackNode.Sub_007E4794(Stream: TStream);
var
  Count, I: Integer;
  S: AnsiString;
begin
  if Stream <> nil then
  begin
    ReadNativeString(Stream, S);
    FName := S;
    Stream.ReadBuffer(FPosition, 12);
    FOriginalPosition := FPosition;
    Stream.Read(FTag, 4);
    Stream.Read(Count, 4);
    ReadNativeString(Stream, S);
    FCategory := S;
    Stream.Seek(Int64(12), soCurrent);
    for I := 0 to Count - 1 do
    begin
      ReadNativeString(Stream, S);
      FLinkNames.Add(S);
    end;
  end;
end;

procedure TXTrackNode.Sub_007E487C(Stream: TStream);
var
  Count, I: Integer;
begin
  if Stream <> nil then
  begin
    WriteNativeString(Stream, FName);
    Stream.WriteBuffer(FPosition, 12);
    Stream.Write(FTag, 4);
    Count := FLinkNames.Count;
    Stream.Write(Count, 4);
    WriteNativeString(Stream, FCategory);
    Sub_004C31D4(Stream, 12);
    for I := 0 to Count - 1 do
      WriteNativeString(Stream, FLinkNames[I]);
  end;
end;

procedure TXTrackNode.Sub_007E4954(Node: TXTrackNode);
var
  I: Integer;
begin
  for I := FNeighbours.Count - 1 downto 0 do
    if Node = TXTrackNode(FNeighbours[I]) then
    begin
      FNeighbours.Delete(I);
      FLinkNames.Delete(I);
    end;
end;

function TXTrackNode.Sub_007E4994(Index: Integer): TXTrackNode;
begin
  if (Index > -1) and (Index < FNeighbours.Count) then
    Result := TXTrackNode(FNeighbours[Index])
  else
    Result := nil;
end;

{ TXDecalTrackNode }

constructor TXDecalTrackNode.Create;
begin
  inherited Create;
  F68 := 0;
  F6C := 0;
  F70 := False;
end;

destructor TXDecalTrackNode.Destroy;
begin
  inherited Destroy;
end;

{ TXDecalTrackNodeList }

destructor TXDecalTrackNodeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXDecalTrackNodeList.Sub_007E60FC(Index: Integer): TXDecalTrackNode;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXDecalTrackNode(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXDecalTrackNodeList.Sub_007E6120: TXDecalTrackNode;
begin
  Result := TXDecalTrackNode.Create;
  Sub_0089DD90(Result);
end;

{ TXTrackNodeList }

constructor TXTrackNodeList.Create;
begin
  inherited Create;
  FTrackPoints := TAffineVectorList.Create;
  FOffset := 0;
  FPathLength := 0;
end;

destructor TXTrackNodeList.Destroy;
begin
  FTrackPoints.Free;
  Clean;
  inherited Destroy;
end;

function TXTrackNodeList.Sub_007E4A40(Index: Integer): TXTrackNode;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTrackNode(Sub_0089DF30(Index))
  else
    Result := nil;
end;

procedure TXTrackNodeList.Sub_007E4A64(Index: Integer);
var
  I, J: Integer;
begin
  for I := 0 to Count - 1 do
    for J := Sub_007E4A40(I).FNeighbours.Count - 1 downto 0 do
      if TXTrackNode(Sub_007E4A40(I).FNeighbours[J]) = Sub_007E4A40(Index) then
      begin
        Sub_007E4A40(I).FNeighbours.Delete(J);
        Sub_007E4A40(I).FLinkNames.Delete(J);
      end;
  Sub_0089E128(Index);
  Sub_007E4AFC;
end;

procedure TXTrackNodeList.Sub_007E4AFC;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    TXTrackNode(List^[I]).FIndex := I;
end;

function TXTrackNodeList.Sub_007E4B18: TXTrackNode;
begin
  Result := TXTrackNode.Create;
  Sub_0089DD90(Result);
  Result.FName := 'TrackNode' + IntToStr(Count - 1);
  Result.FIndex := Count - 1;
end;

function TXTrackNodeList.Sub_007E4BA4(const Category: AnsiString; Tag: Integer; X, Y, Z: Single;
  Merge: Boolean): TXTrackNode;
var
  I: Integer;
begin
  if Merge then
    for I := 0 to Count - 1 do
      if Sub_004A3910(Sub_007E4A40(I).FPosition, Sub_004A2144(X, Y, Z)) < 0.000001 then
      begin
        Sub_007E4A40(I).FCategory := Category;
        Result := Sub_007E4A40(I);
        Exit;
      end;
  Result := Sub_007E4B18;
  Result.Sub_007E4758(Sub_004A2144(X, Y, Z));
  Result.FTag := Tag;
  Result.FCategory := Category;
end;

function TXTrackNodeList.Sub_007E4C6C(Node: TXTrackNode): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if Node = Sub_007E4A40(I) then
    begin
      Result := I;
      Break;
    end;
end;

function TXTrackNodeList.Sub_007E4CA8(Name: AnsiString): TXTrackNode;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_007E4A40(I).FName = Name then
    begin
      Result := Sub_007E4A40(I);
      Break;
    end;
end;

function TXTrackNodeList.Sub_007E4D2C(Position: TAffineVector): TXTrackNode;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Sub_0050FD4C(Position, Sub_007E4A40(I).FPosition) then
    begin
      Result := Sub_007E4A40(I);
      Exit;
    end;
  Result := nil;
end;

function TXTrackNodeList.Sub_007E4D78(Node: TXTrackNode): Integer;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Node = Sub_007E4A40(I) then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

procedure TXTrackNodeList.Sub_007E4DA8(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    Clean;
    Stream.Read(FOffset, 4);
    Stream.Read(N, 4);
    Stream.Seek(Int64(16), soCurrent);
    for I := 0 to N - 1 do
      Sub_007E4B18.Sub_007E4794(Stream);
    Sub_007E4E68;
  end;
end;

procedure TXTrackNodeList.Sub_007E4E0C(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    Stream.Write(FOffset, 4);
    N := Count;
    Stream.Write(N, 4);
    Sub_004C31D4(Stream, 16);
    for I := 0 to Count - 1 do
      Sub_007E4A40(I).Sub_007E487C(Stream);
  end;
end;

procedure TXTrackNodeList.Sub_007E4E68;
var
  I, J: Integer;
  Node, Other: TXTrackNode;
begin
  for I := 0 to Count - 1 do
  begin
    Node := Sub_007E4A40(I);
    Node.FNeighbours.Clear;
    for J := 0 to Node.FLinkNames.Count - 1 do
    begin
      Other := Sub_007E4CA8(Node.FLinkNames[J]);
      if Other <> nil then
        Node.FNeighbours.Add(Other);
    end;
  end;
  Sub_007E4F34;
end;

procedure TXTrackNodeList.Sub_007E4F34;
var
  I, J: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to Sub_007E4A40(I).FNeighbours.Count - 1 do
      if TXTrackNode(Sub_007E4A40(I).FNeighbours[J]).FLinkNames.IndexOf(Sub_007E4A40(I).FName) = -1 then
      begin
        TXTrackNode(Sub_007E4A40(I).FNeighbours[J]).FLinkNames.Add(Sub_007E4A40(I).FName);
        TXTrackNode(Sub_007E4A40(I).FNeighbours[J]).FNeighbours.Add(Sub_007E4A40(I));
      end;
end;

procedure TXTrackNodeList.Sub_007E4FF8(Dist: Single);
var
  P, Q, R: TXTrackNode;
  I, K, M: Integer;
  Found: Boolean;
  V: TAffineVector;
begin
  P := nil;
  for I := 0 to Count - 1 do
  begin
    Sub_007E4A40(I).FVisited := False;
    if Sub_007E4A40(I).FTag = 1 then
      P := Sub_007E4A40(I);
  end;
  if P <> nil then
    repeat
      Found := False;
      for K := P.FNeighbours.Count - 1 downto 0 do
        if TXTrackNode(P.FNeighbours[K]).FTag = 1 then
        begin
          Q := P.Sub_007E4994(K);
          for M := Count - 1 downto 0 do
            if Sub_007E4A40(M).FTag = 1 then
            begin
              R := Sub_007E4A40(M);
              if (P <> R) and (R <> Q) then
              begin
                Sub_0050E688(R.FPosition, P.FPosition, Sub_00510528(P.FPosition, Q.FPosition), V);
                if Sub_004A3910(V, R.FPosition) <= Dist then
                  if Sub_004A29D0(Sub_00510528(V, P.FPosition), Sub_00510528(V, Q.FPosition)) <= 0 then
                    if Sub_004A3528(Sub_004A2504(P.FPosition, R.FPosition),
                      Sub_004A2504(Q.FPosition, R.FPosition)) <= 0 then
                    begin
                      P.Sub_007E4954(Q);
                      Sub_007E5C58(P, R);
                      Sub_007E5C58(R, Q);
                      Found := True;
                      P.FVisited := False;
                      Q.FVisited := False;
                      R.FVisited := False;
                      Break;
                    end;
              end;
            end;
          if Found then
            Break;
        end;
      if not Found then
        P.FVisited := True;
      P := nil;
      for I := 0 to Count - 1 do
        if (not Sub_007E4A40(I).FVisited) and (Sub_007E4A40(I).FTag = 1) then
        begin
          P := Sub_007E4A40(I);
          Break;
        end;
    until P = nil;
end;

procedure TXTrackNodeList.Sub_007E5220(const Category: AnsiString);
var
  I: Integer;
  Node: TXTrackNode;
begin
  if Category = '' then
    Clean
  else
    for I := Count - 1 downto 0 do
    begin
      Node := Sub_007E4A40(I);
      if SameText(Node.FCategory, Category) then
        Sub_007E4A64(I);
    end;
end;

function TXTrackNodeList.Sub_007E526C(First, Last: TXTrackNode): Single;
var
  DX2: Extended;
begin
  DX2 := Sqr(First.FPosition[0] - Last.FPosition[0]);
  Result := Sqrt(Sqr(First.FPosition[2] - Last.FPosition[2]) + DX2) * Last.FCostMultiplier;
end;

function TXTrackNodeList.Sub_007E52A4(First, Last: Integer; ClearPoints: Boolean): Boolean;
var
  Found, ContinueSearch: Boolean;
  Start, Finish, Current, Node, Neighbour: TXTrackNode;
  PathStart, Total, I: Integer;
  Weight: Single;
  Sum: Extended;
begin
  Found := False;
  if Sub_004A6B30(First, 0, Count - 1) and Sub_004A6B30(Last, 0, Count - 1) then
  begin
    Start := Sub_007E4A40(First);
    Finish := Sub_007E4A40(Last);
    if ClearPoints then
      FTrackPoints.Sub_004A96C4;
    if Last = First then
    begin
      FTrackPoints.Sub_004A9C10(Start.FOriginalPosition);
      FPathLength := 0;
      Found := True;
    end
    else
    begin
      for I := 0 to Count - 1 do
      begin
        Node := Sub_007E4A40(I);
        Node.FPathDistance := 3.4E38;
        Node.FVisited := False;
        Node.FPrevious := nil;
      end;
      Start.FPathDistance := 0;
      ContinueSearch := True;
      while ContinueSearch do
      begin
        for I := 0 to Sub_007E4A40(First).FNeighbours.Count - 1 do
        begin
          Neighbour := TXTrackNode(Sub_007E4A40(First).FNeighbours[I]);
          if (Neighbour = Finish) or Neighbour.FEnabled then
            if not Neighbour.FVisited then
            begin
              Weight := Sub_007E526C(Sub_007E4A40(First), Neighbour);
              Sum := Sub_007E4A40(First).FPathDistance + Weight;
              if NotTrue(Sum >= Neighbour.FPathDistance) then  { 7E545F }
              begin
                Neighbour.FPathDistance := Sub_007E4A40(First).FPathDistance + Weight;
                Neighbour.FPrevious := Sub_007E4A40(First);
              end
              else
              begin
                Sum := Sub_007E4A40(First).FPathDistance + Weight;
                { 7E5496 }
                if not ((Sum < Neighbour.FPathDistance) or (Sum > Neighbour.FPathDistance)) and
                  (Neighbour.FPrevious <> nil) and
                  (Sub_007E4A40(First).FCostMultiplier > Neighbour.FPrevious.FCostMultiplier) then
                begin
                  Neighbour.FPathDistance := Sub_007E4A40(First).FPathDistance + Weight;
                  Neighbour.FPrevious := Sub_007E4A40(First);
                end;
              end;
            end;
        end;
        Sub_007E4A40(First).FVisited := True;
        Weight := 3.4E38;
        First := -1;
        for I := 0 to Count - 1 do
          if (Sub_007E4A40(I) = Finish) or Sub_007E4A40(I).FEnabled then
            if not Sub_007E4A40(I).FVisited then
              if NotTrue(Sub_007E4A40(I).FPathDistance >= Weight) then  { 7E558E }
              begin
                First := I;
                Weight := Sub_007E4A40(I).FPathDistance;
              end;
        ContinueSearch := First > -1;
        if Finish.FVisited then
          ContinueSearch := False;
      end;
      if Finish.FVisited then
      begin
        PathStart := FTrackPoints.Count;
        Current := Finish;
        while Current <> Start do
        begin
          FTrackPoints.Sub_004A9C10(Current.FOriginalPosition);
          Current := Current.FPrevious;
        end;
        FTrackPoints.Sub_004A9C10(Current.FOriginalPosition);
        for I := FTrackPoints.Count - 1 downto PathStart do
          if Sub_005103E0(FTrackPoints.Sub_004A9D98(I), FTrackPoints.Sub_004A9D98(I - 1)) < 0.000001 then
            FTrackPoints.Sub_004A96E8(I);
        Total := FTrackPoints.Count;
        for I := PathStart to PathStart + (Total - PathStart - 1) div 2 do
          FTrackPoints.Sub_004A9770(I, Total - (I - PathStart) - 1);
        Found := True;
        FPathLength := Finish.FPathDistance;
      end
      else
      begin
        Found := False;
        FPathLength := 0;
      end;
    end;
  end;
  Result := Found;
end;

function TXTrackNodeList.Sub_007E56BC(First, Last: TXTrackNode; ClearPoints: Boolean): Boolean;
var
  FirstIndex, LastIndex: Integer;
begin
  FirstIndex := Sub_007E4C6C(First);
  LastIndex := Sub_007E4C6C(Last);
  if (FirstIndex > -1) and (LastIndex > -1) then
    Result := Sub_007E52A4(FirstIndex, LastIndex, ClearPoints)
  else
    Result := False;
end;

function TXTrackNodeList.Sub_007E56FC(First, Last: TXTrackNode): Boolean;
var
  I: Integer;
begin
  if First = Last then
  begin
    Result := True;
    Exit;
  end;
  if (First = nil) or (Last = nil) then
  begin
    Result := False;
    Exit;
  end;
  Sub_007E4D78(First);
  Sub_007E4D78(Last);
  for I := 0 to Count - 1 do
  begin
    Sub_007E4A40(I).FPathDistance := -1.0;
    Sub_007E4A40(I).FVisited := False;
  end;
  First.FPathDistance := 1.0;
  while (Last.FPathDistance < 0) and (First <> nil) do
  begin
    for I := 0 to First.FNeighbours.Count - 1 do
      TXTrackNode(First.FNeighbours[I]).FPathDistance := 1.0;
    First.FVisited := True;
    First := nil;
    for I := 0 to Count - 1 do
      if (Sub_007E4A40(I).FPathDistance > 0) and not Sub_007E4A40(I).FVisited then
      begin
        First := Sub_007E4A40(I);
        Break;
      end;
  end;
  Result := Last.FPathDistance > 0;
end;

function TXTrackNodeList.Sub_007E580C(const First, Last: TAffineVector; Append: Boolean;
  FirstTag, LastTag: Integer): Boolean;
var
  Start, Finish: TXTrackNode;
begin
  Start := Sub_007E5890(FirstTag, First[0], First[2]);
  Finish := Sub_007E5890(LastTag, Last[0], Last[2]);
  if Finish = Start then
    Result := False
  else
  begin
    Result := Sub_007E56BC(Start, Finish, True);
    if Result then
    begin
      if Append then
        FTrackPoints.Sub_004A9C10(Last);
      Sub_007E5D78(First);
    end;
  end;
end;

function TXTrackNodeList.Sub_007E5890(Tag: Integer; X, Z: Single): TXTrackNode;
var
  Best: TXTrackNode;
  Distance, Minimum: Single;
  DX2: Extended;
  I: Integer;
begin
  Minimum := 3.4E38;
  Best := nil;
  for I := 0 to Count - 1 do
    if (Tag = -1) or (Sub_007E4A40(I).FTag = Tag) then
      if Sub_007E5E64(Sub_007E4A40(I), X, Z) then
      begin
        DX2 := Sqr(Sub_007E4A40(I).FPosition[0] - X);
        Distance := Sqr(Sub_007E4A40(I).FPosition[2] - Z) + DX2;
        if NotTrue(Distance >= Minimum) then  { 7E5924 }
        begin
          Minimum := Distance;
          Best := Sub_007E4A40(I);
        end;
      end;
  Result := Best;
end;

procedure TXTrackNodeList.Sub_007E594C;
var
  I: Integer;
  Point: TAffineVector;
begin
  for I := 0 to Count - 1 do
  begin
    Point := Sub_004A2144(Random * FOffset, 0, 0);
    Sub_004A3B9C(Point, Random * 2 * Pi);
    Sub_007E4A40(I).FOriginalPosition := Sub_004A2338(Sub_007E4A40(I).FPosition, Point);
  end;
end;

procedure TXTrackNodeList.Sub_007E59F0(AGroup: TObject; AList: TAffineVectorList);
var
  Eps: Single;
  T, D: TAffineVector;
  I, J: Integer;
begin
  I := 0;
  Eps := 0.001;
  while I < AList.Count - 1 do
  begin
    J := I + 2;
    while J < AList.Count do
    begin
      D := Sub_004A2504(AList.List^[J], AList.List^[I]);
      TXGroup(AGroup).Sub_007B5434(AList.List^[I], D, Sub_004A3910(AList.List^[I], AList.List^[J]), Eps, T);
      if Sub_004A3950(T, AList.List^[J]) >= Eps then
        Break;
      AList.Sub_004A96E8(J - 1);
    end;
    Inc(I);
  end;
end;

function TXTrackNodeList.Sub_007E5AA4(AGroup: TObject; P1, P2: TAffineVector): Boolean;
var
  N1, N2: TXTrackNode;
  Path: TXPath;
  L: TAffineVectorList;
  Cell: TXPathCell;
begin
  if AGroup is TXGroup then
  begin
    N1 := Sub_007E5890(-1, P1[0], P1[2]);
    N2 := Sub_007E5890(-1, P2[0], P2[2]);
    Sub_007E594C;
    L := TAffineVectorList.Create;
    Path := TXGroup(AGroup).CollisionInterface.FPath;
    TXWorld(TXGroup(AGroup).CollisionInterface.FWorld).Sub_007D9374(P1, Cell);
    Path.FStart := Cell;
    TXWorld(TXGroup(AGroup).CollisionInterface.FWorld).Sub_007D9374(N1.FOriginalPosition, Cell);
    Path.FGoal := Cell;
    Path.Sub_0085DDF0;
    Path.Sub_0085F800(L);
    Sub_007E59F0(AGroup, L);
    L.Sub_004A96E8(L.Count - 1);
    FTrackPoints.Sub_004A96C4;
    FTrackPoints.Assign(L);
    Result := Sub_007E56BC(N1, N2, False);
    if Result then
    begin
      TXWorld(TXGroup(AGroup).CollisionInterface.FWorld).Sub_007D9374(N2.FOriginalPosition, Cell);
      Path.FStart := Cell;
      TXWorld(TXGroup(AGroup).CollisionInterface.FWorld).Sub_007D9374(P2, Cell);
      Path.FGoal := Cell;
      Path.Sub_0085DDF0;
      Path.Sub_0085F800(L);
      Sub_007E59F0(AGroup, L);
      L.Sub_004A96E8(0);
      FTrackPoints.Sub_004A9D4C(L);
    end
    else
      FTrackPoints.Sub_004A96C4;
    L.Destroy;
  end
  else
    Result := False;
end;

procedure TXTrackNodeList.Sub_007E5C58(First, Last: TXTrackNode);
begin
  if (First <> nil) and (Last <> nil) then
  begin
    if First.FNeighbours.IndexOf(Last) = -1 then
    begin
      First.FNeighbours.Add(Last);
      First.FLinkNames.Add(Last.FName);
    end;
    if Last.FNeighbours.IndexOf(First) = -1 then
    begin
      Last.FNeighbours.Add(First);
      Last.FLinkNames.Add(First.FName);
    end;
  end;
end;

procedure TXTrackNodeList.Sub_007E5CB0(First, Last: TXTrackNode);
begin
  if (First <> nil) and (Last <> nil) then
    if First.FNeighbours.IndexOf(Last) = -1 then
    begin
      First.FNeighbours.Add(Last);
      First.FLinkNames.Add(Last.FName);
    end;
end;

function TXTrackNodeList.Sub_007E5CE4(Tag: Integer): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if Tag = Sub_007E4A40(I).FTag then
      Inc(Result);
end;

function TXTrackNodeList.Sub_007E5D1C(Tag, Index: Integer): TXTrackNode;
var
  I, Found: Integer;
begin
  Result := nil;
  Found := -1;
  for I := 0 to Count - 1 do
    if Sub_007E4A40(I).FTag = Tag then
    begin
      Inc(Found);
      if Found = Index then
      begin
        Result := Sub_007E4A40(I);
        Break;
      end;
    end;
end;

procedure TXTrackNodeList.Sub_007E5D78(const First: TAffineVector);
var
  A, B: TAffineVector;
begin
  while FTrackPoints.Count > 1 do
  begin
    A := Sub_004A2504(FTrackPoints.Sub_004A9D98(0), First);
    B := Sub_004A2504(FTrackPoints.Sub_004A9D98(1), FTrackPoints.Sub_004A9D98(0));
    A[1] := 0;
    B[1] := 0;
    if Sub_004A3528(A, B) < -0.8 then
      FTrackPoints.Sub_004A96E8(0)
    else
      Break;
  end;
end;

function TXTrackNodeList.Sub_007E5E24(const Category: AnsiString): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if Sub_007E4A40(I).FCategory = Category then
      Inc(Result);
end;

function TXTrackNodeList.Sub_007E5E64(Node: TXTrackNode; X, Z: Single): Boolean;
var
  Point, Center: TAffineVector;
  CosAngle: Extended;
begin
  if not Node.FConeEnabled then
  begin
    Result := True;
    Exit;
  end;
  Point := Sub_004A2144(X, 0, Z);
  Center := Node.FConeCenter;
  Center[1] := 0;
  Point := Sub_004A2504(Point, Center);
  CosAngle := Cos(Sub_004A64E4(Node.FConeAngle));
  if NotTrue(CosAngle >= Sub_004A3528(Point, Node.FConeDirection)) then  { 7E5EE2 }
    Result := True
  else
    Result := False;
end;

{ TXTrackNodeSet }

constructor TXTrackNodeSet.Create;
begin
  inherited Create;
  FActiveListIndex := -1;
end;

destructor TXTrackNodeSet.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTrackNodeSet.Sub_007E5F5C(Index: Integer): TXTrackNodeList;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTrackNodeList(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXTrackNodeSet.Sub_007E5F80: TXTrackNodeList;
begin
  Result := TXTrackNodeList.Create;
  Sub_0089DD90(Result);
  FActiveListIndex := Count - 1;
end;

function TXTrackNodeSet.Sub_007E5FA8: TXTrackNodeList;
begin
  Result := Sub_007E5F5C(FActiveListIndex);
end;

procedure TXTrackNodeSet.Sub_007E5FB4(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    Clean;
    Stream.Read(N, 4);
    for I := 0 to N - 1 do
      Sub_007E5F80.Sub_007E4DA8(Stream);
    Stream.Read(FActiveListIndex, 4);
  end;
end;

procedure TXTrackNodeSet.Sub_007E6010(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    N := Count;
    Stream.Write(N, 4);
    for I := 0 to Count - 1 do
      Sub_007E5F5C(I).Sub_007E4E0C(Stream);
    Stream.Write(FActiveListIndex, 4);
  end;
end;

{ TXRiverKeyPointsList }

destructor TXRiverKeyPointsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

end.
