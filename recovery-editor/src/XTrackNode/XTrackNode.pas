unit XTrackNode;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWSerializer;

type
  TXTrackNode = class;
  TXTrackNodeList = class;
  TXTrackNodeSet = class;
  TXDecalTrackNode = class;
  TXDecalTrackNodeList = class;
  TXRiverKeyPoint = class;
  TXRiverKeyPointsList = class;

  TXTrackNode = class(TObject)
  public
    FIndex: Integer;
    FName: string;
    FCategory: string;
    FPosition: TAffineVector;
    FCostMultiplier: Single;
    FTag: Integer;
    FLinkNames: TStringList;
    FNeighbours: TList;
    FConeEnabled: Boolean;
    ConeCenter: TAffineVector;
    ConeDirection: TAffineVector;
    FConeAngle: Single;
    FEnabled: Boolean;
    OriginalPosition: TAffineVector;
    FPathDistance: Single;
    FVisited: Boolean;
    FPrevious: TXTrackNode;
    constructor Create; virtual; // @00958094
    destructor Destroy; virtual; // @0095817C
    procedure SetPosition(Value: TAffineVector); // @009581B8
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @009581F4
    procedure LoadFromBinStream(Stream: TStream); // @00958380
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @00958468
    procedure SaveToBinStream(Stream: TStream); // @009585B8
    procedure DeleteNeighbourNode(Node: TXTrackNode); // @00958690
    function GetNeighbourNode(Index: Integer): TXTrackNode; // @009586D0
    property NeighbourNode[Index: Integer]: TXTrackNode read GetNeighbourNode;
    property Category: string read FCategory write FCategory;
    property ConeAngle: Single read FConeAngle write FConeAngle;
    property ConeEnabled: Boolean read FConeEnabled write FConeEnabled;
    property CostMultiplier: Single read FCostMultiplier write FCostMultiplier;
    property Enabled: Boolean read FEnabled write FEnabled;
    property Index: Integer read FIndex write FIndex;
    property LinkNames: TStringList read FLinkNames write FLinkNames;
    property Name: string read FName write FName;
    property Neighbours: TList read FNeighbours write FNeighbours;
    property PathDistance: Single read FPathDistance write FPathDistance;
    property Position: TAffineVector read FPosition write SetPosition;
    property Previous: TXTrackNode read FPrevious write FPrevious;
    property Tag: Integer read FTag write FTag;
    property Visited: Boolean read FVisited write FVisited;
  end;

  TXTrackNodeList = class(TPersistentObjectList)
  public
    FTrackPoints: TAffineVectorList;
    FOffset: Single;
    FPathLength: Single;
    constructor Create; override; // @009586F8
    destructor Destroy; override; // @00958748
    function GetTrackNode(Index: Integer): TXTrackNode; // @0095877C
    procedure DeleteTrackNode(Index: Integer); // @009587A0
    procedure DoCAChIngIndiCIes; // @00958838
    function AddTrackNode: TXTrackNode; overload; // @00958854
    function AddTrackNode(A0: Pointer; const A1: string; A2: Integer; A3, A4, A5: Single; A6: Integer): Integer; overload; // @009588E0
    function IndexOf(Node: TXTrackNode): Integer; // @009589A8
    function GetTrackNodeByName(Name: string): TXTrackNode; // @009589E4
    function GetTrackNodeByPosition(Position: TAffineVector): TXTrackNode; // @00958A68
    function GetIndexByName(const S: string): Integer;
    function GetIndexByTrackNode(Node: TXTrackNode): Integer; // @00958AB4
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    procedure LoadFromBinStream(Stream: TStream); // @00958AE4
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    procedure SaveToBinStream(Stream: TStream); // @00958B48
    procedure FindNeighbourNodesByNames; // @00958BA4
    procedure ReflectTrackNodeConnections; // @00958C70
    procedure DeleteRepeatIngTrackNodes;
    procedure MergeTrackNodes(Value: Single); // @00958D34
    procedure BreakConnectionsByTrackNodes(Dist: Single); // @00958ED4
    procedure ClearByGroup(const Category: string); // @009590FC
    function TrackNodesDist(First, Last: TXTrackNode): Single; // @00959148
    function GetTrackNodePath(First, Last: Integer; ClearPoints: Boolean): Boolean; overload; // @00959180
    function GetTrackNodePath(First, Last: TXTrackNode; ClearPoints: Boolean): Boolean; overload; // @00959598
    function PathExist(First, Last: TXTrackNode): Boolean; // @009595D8
    function GetNormalPathBetweenTrackNodes(Index, Index2: Integer; AObject: TObject; AValue: TAffineVectorList): Boolean;
    function GetSimplePointsPath(const First, Last: TAffineVector; Append: Boolean; FirstTag, LastTag: Integer): Boolean; // @009596E8
    function GetNearestTrackNode(Tag, Value: Single; Index: Integer): TXTrackNode; // @0095976C
    procedure OffsetTrackNodePositions; // @00959828
    procedure MakeTrace(AGroup: TObject; AList: TAffineVectorList); // @009598CC
    function GetPointsGroupPath(AGroup: TObject; P1, P2: TAffineVector): Boolean; // @00959980
    function GetPointsPath(const V, V2: TAffineVector): Boolean;
    procedure CopyTrackPointSTOGameObject(AObject: TObject; Value: Boolean);
    procedure AddConnection(First, Last: TXTrackNode); // @00959B34
    procedure AddOneSideConnection(First, Last: TXTrackNode); // @00959B8C
    function GetLayerTrackNodesCount(Tag: Integer): Integer; // @00959BC0
    function GetTrackNodeByLayerByIndex(Tag, Index: Integer): TXTrackNode; // @00959BF8
    procedure DeleteWrongTrackPoints(const First: TAffineVector); // @00959C54
    function GetTrackNodesCountByGroup(const Category: string): Integer; // @00959D00
    function IsPositionInTrackNodeArea(Value, Value2: Single; ATrackNode: TXTrackNode): Boolean; // @00959D40
    property TrackPoints: TAffineVectorList read FTrackPoints write FTrackPoints;
    property Offset: Single read FOffset write FOffset;
    property PathLength: Single read FPathLength write FPathLength;
    property TrackNode[Index: Integer]: TXTrackNode read GetTrackNode;
    property TrackNodeByName[Name: string]: TXTrackNode read GetTrackNodeByName;
    property TrackNodeByPosition[Position: TAffineVector]: TXTrackNode read GetTrackNodeByPosition;
    property IndexByTrackNode[Node: TXTrackNode]: Integer read GetIndexByTrackNode;
    property LayerTrackNodesCount[Tag: Integer]: Integer read GetLayerTrackNodesCount;
    property TrackNodeByLayerByIndex[Tag: Integer; Index: Integer]: TXTrackNode read GetTrackNodeByLayerByIndex;
    property TrackNodesCountByGroup[const Category: string]: Integer read GetTrackNodesCountByGroup;
  end;

  TXTrackNodeSet = class(TPersistentObjectList)
  public
    FActiveListIndex: Integer;
    constructor Create; override; // @00959DD0
    destructor Destroy; override; // @00959E0C
    function GetTrackNodeList(Index: Integer): TXTrackNodeList; // @00959E38
    function AddTrackNodeList: TXTrackNodeList; // @00959E5C
    function GetActiveTrackNodeList: TXTrackNodeList; // @00959E84
    procedure LoadFromBinStream(Stream: TStream);
    procedure SaveToFile(Stream: string); // @00959E90
    procedure SaveToBinStream(Stream: TStream); // @00959EEC
    property ActiveListIndex: Integer read FActiveListIndex write FActiveListIndex;
    property TrackNodeList[Index: Integer]: TXTrackNodeList read GetTrackNodeList;
    property ActiveTrackNodeList: TXTrackNodeList read GetActiveTrackNodeList;
  end;

  TXDecalTrackNode = class(TXTrackNode)
  public
    F68: Integer;
    F6C: Integer;
    F70: Boolean;
    constructor Create; override; // @00959F40
    destructor Destroy; override; // @00959F84
  end;

  TXDecalTrackNodeList = class(TPersistentObjectList)
  public
    destructor Destroy; override; // @00959FAC
    function GetDecalTrackNode(Index: Integer): TXDecalTrackNode; // @00959FD8
    function AddDecalTrackNode: TXDecalTrackNode; // @00959FFC
    property DecalTrackNode[Index: Integer]: TXDecalTrackNode read GetDecalTrackNode;
  end;

  TXRiverKeyPoint = class(TXDecalTrackNode)
  public
    F74: Integer;
    FStart: Boolean;
    FDelta: Boolean;
    constructor Create; override; // @0095A01C
    destructor Destroy; override; // @0095A060
    function GetNeighbourNode(Index: Integer): TXRiverKeyPoint; // @0095A088
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @0095A09C
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @0095A0F4
    property Delta: Boolean read FDelta write FDelta;
    property Start: Boolean read FStart write FStart;
  end;

  TXRiverKeyPointsList = class(TXTrackNodeList)
  public
    destructor Destroy; override; // @0095A148
    function GetRiverKeyPoint(Index: Integer): TXRiverKeyPoint; // @0095A174
    function AddRiverKeyPoint: TXRiverKeyPoint; // @0095A198
    procedure LoadFromFile(S: string); // @0095A21C
    procedure LoadFromStream(Stream: TStream); // @0095A2B4
    procedure SaveToFile(const S: string); // @0095A36C
    procedure SaveToStream(Stream: TStream); // @0095A3BC
    property RiverKeyPoint[Index: Integer]: TXRiverKeyPoint read GetRiverKeyPoint;
  end;

implementation

uses
  OSWApplicationFileIO, XMath, OSWGeometry, XGroup, XWorld, XPath, XCollisionMask;

constructor TXTrackNode.Create; {@00958094}
begin
end;

destructor TXTrackNode.Destroy; {@0095817C}
begin
end;

procedure TXTrackNode.SetPosition(Value: TAffineVector); {@009581B8}
begin
end;

procedure TXTrackNode.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Nodes: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    FName := AParserStruct.ReadAsString('Name', FName);
    FCategory := AParserStruct.ReadAsString('Group', FCategory);
    SetPosition(AParserStruct.ReadAsAffineVector('Position', FPosition));
    FCostMultiplier := AParserStruct.ReadAsSingle('DistFactor', FCostMultiplier);
    Nodes := AParserStruct.GetChild('NeighbourNodes');
    if Nodes <> nil then
    begin
      FLinkNames.Clear;
      for I := 0 to Nodes.GetCount - 1 do
        FLinkNames.Add(Nodes.GetChildByIndex(I).ReadAsString('Name', ''));
    end;
  end;
end;

procedure TXTrackNode.LoadFromBinStream(Stream: TStream); {@00958380}
begin
end;

procedure TXTrackNode.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  Nodes, Node: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsString('Group', FCategory);
    AParserStruct.WriteAsAffineVector('Position', FPosition);
    AParserStruct.WriteAsSingle('DistFactor', FCostMultiplier);
    Nodes := AParserStruct.AddChild('NeighbourNodes');
    for I := 0 to FLinkNames.Count - 1 do
    begin
      Node := Nodes.AddChild('*');
      Node.WriteAsString('Name', FLinkNames[I]);
    end;
  end;
end;

procedure TXTrackNode.SaveToBinStream(Stream: TStream); {@009585B8}
begin
end;

procedure TXTrackNode.DeleteNeighbourNode(Node: TXTrackNode); {@00958690}
begin
end;

function TXTrackNode.GetNeighbourNode(Index: Integer): TXTrackNode; {@009586D0}
begin
end;

constructor TXTrackNodeList.Create; {@009586F8}
begin
end;

destructor TXTrackNodeList.Destroy; {@00958748}
begin
end;

function TXTrackNodeList.GetTrackNode(Index: Integer): TXTrackNode; {@0095877C}
begin
end;

procedure TXTrackNodeList.DeleteTrackNode(Index: Integer); {@009587A0}
begin
end;

procedure TXTrackNodeList.DoCAChIngIndiCIes; {@00958838}
begin
end;

function TXTrackNodeList.AddTrackNode: TXTrackNode; {@00958854}
begin
end;

function TXTrackNodeList.AddTrackNode(A0: Pointer; const A1: string; A2: Integer; A3, A4, A5: Single; A6: Integer): Integer; {@009588E0}
begin
end;

function TXTrackNodeList.IndexOf(Node: TXTrackNode): Integer; {@009589A8}
begin
end;

function TXTrackNodeList.GetTrackNodeByName(Name: string): TXTrackNode; {@009589E4}
begin
end;

function TXTrackNodeList.GetTrackNodeByPosition(Position: TAffineVector): TXTrackNode; {@00958A68}
begin
end;

function TXTrackNodeList.GetIndexByTrackNode(Node: TXTrackNode): Integer; {@00958AB4}
begin
end;

procedure TXTrackNodeList.LoadFromBinStream(Stream: TStream); {@00958AE4}
begin
end;

procedure TXTrackNodeList.SaveToBinStream(Stream: TStream); {@00958B48}
begin
end;

procedure TXTrackNodeList.FindNeighbourNodesByNames;
var
  I, J: Integer;
  Other: TXTrackNode;
begin
  for I := 0 to Count - 1 do
    with GetTrackNode(I) do
    begin
      FNeighbours.Clear;
      for J := 0 to FLinkNames.Count - 1 do
      begin
        Other := GetTrackNodeByName(FLinkNames[J]);
        if Other <> nil then
          FNeighbours.Add(Other);
      end;
    end;
  ReflectTrackNodeConnections;
end;

procedure TXTrackNodeList.ReflectTrackNodeConnections; {@00958C70}
begin
end;

procedure TXTrackNodeList.MergeTrackNodes(Value: Single);
var
  I, J, K: Integer;
  Node: TXTrackNode;
begin
  for I := Count - 1 downto 0 do
    for J := Count - 1 downto I + 1 do
      if VectorDistance2D(GetTrackNode(I).FPosition, GetTrackNode(J).FPosition) < Value then
      begin
        for K := 0 to GetTrackNode(J).FLinkNames.Count - 1 do
          if GetTrackNode(I) <> GetTrackNode(J).GetNeighbourNode(K) then
            if GetTrackNode(I).FLinkNames.IndexOf(GetTrackNode(J).FLinkNames[K]) = -1 then
            begin
              Node := GetTrackNode(J).GetNeighbourNode(K);
              GetTrackNode(I).FLinkNames.Add(Node.FName);
              GetTrackNode(I).FNeighbours.Add(Node);
              Node.FNeighbours.Add(GetTrackNode(I));
              Node.FLinkNames.Add(GetTrackNode(I).FName);
            end;
        DeleteTrackNode(J);
      end;
end;

procedure TXTrackNodeList.BreakConnectionsByTrackNodes(Dist: Single); {@00958ED4}
begin
end;

procedure TXTrackNodeList.ClearByGroup(const Category: string); {@009590FC}
begin
end;

function TXTrackNodeList.TrackNodesDist(First, Last: TXTrackNode): Single; {@00959148}
begin
end;

function TXTrackNodeList.GetTrackNodePath(First, Last: Integer; ClearPoints: Boolean): Boolean; {@00959180}
begin
end;

function TXTrackNodeList.GetTrackNodePath(First, Last: TXTrackNode; ClearPoints: Boolean): Boolean; {@00959598}
begin
end;

function TXTrackNodeList.PathExist(First, Last: TXTrackNode): Boolean; {@009595D8}
begin
end;

function TXTrackNodeList.GetSimplePointsPath(const First, Last: TAffineVector; Append: Boolean; FirstTag, LastTag: Integer): Boolean; {@009596E8}
begin
end;

function TXTrackNodeList.GetNearestTrackNode(Tag, Value: Single; Index: Integer): TXTrackNode; {@0095976C}
begin
end;

procedure TXTrackNodeList.OffsetTrackNodePositions; {@00959828}
begin
end;

procedure TXTrackNodeList.MakeTrace(AGroup: TObject; AList: TAffineVectorList); {@009598CC}
begin
end;

function TXTrackNodeList.GetPointsGroupPath(AGroup: TObject; P1, P2: TAffineVector): Boolean; {@00959980}
begin
end;

procedure TXTrackNodeList.AddConnection(First, Last: TXTrackNode); {@00959B34}
begin
end;

procedure TXTrackNodeList.AddOneSideConnection(First, Last: TXTrackNode); {@00959B8C}
begin
end;

function TXTrackNodeList.GetLayerTrackNodesCount(Tag: Integer): Integer; {@00959BC0}
begin
end;

function TXTrackNodeList.GetTrackNodeByLayerByIndex(Tag, Index: Integer): TXTrackNode; {@00959BF8}
begin
end;

procedure TXTrackNodeList.DeleteWrongTrackPoints(const First: TAffineVector); {@00959C54}
begin
end;

function TXTrackNodeList.GetTrackNodesCountByGroup(const Category: string): Integer; {@00959D00}
begin
end;

function TXTrackNodeList.IsPositionInTrackNodeArea(Value, Value2: Single; ATrackNode: TXTrackNode): Boolean; {@00959D40}
begin
end;

constructor TXTrackNodeSet.Create; {@00959DD0}
begin
end;

destructor TXTrackNodeSet.Destroy; {@00959E0C}
begin
end;

function TXTrackNodeSet.GetTrackNodeList(Index: Integer): TXTrackNodeList; {@00959E38}
begin
end;

function TXTrackNodeSet.AddTrackNodeList: TXTrackNodeList; {@00959E5C}
begin
end;

function TXTrackNodeSet.GetActiveTrackNodeList: TXTrackNodeList; {@00959E84}
begin
end;

procedure TXTrackNodeSet.SaveToFile(Stream: string); {@00959E90}
begin
end;

procedure TXTrackNodeSet.SaveToBinStream(Stream: TStream); {@00959EEC}
begin
end;

constructor TXDecalTrackNode.Create; {@00959F40}
begin
end;

destructor TXDecalTrackNode.Destroy; {@00959F84}
begin
end;

destructor TXDecalTrackNodeList.Destroy; {@00959FAC}
begin
end;

function TXDecalTrackNodeList.GetDecalTrackNode(Index: Integer): TXDecalTrackNode; {@00959FD8}
begin
end;

function TXDecalTrackNodeList.AddDecalTrackNode: TXDecalTrackNode; {@00959FFC}
begin
end;

constructor TXRiverKeyPoint.Create;
begin
  inherited Create;
  FStart := False;
  FDelta := False;
  F74 := 0;
end;

destructor TXRiverKeyPoint.Destroy;
begin
  inherited Destroy;
end;

function TXRiverKeyPoint.GetNeighbourNode(Index: Integer): TXRiverKeyPoint;
begin
  Result := TXRiverKeyPoint(inherited GetNeighbourNode(Index));
end;

procedure TXRiverKeyPoint.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    inherited LoadFromStruct(AParserStruct);
    FStart := AParserStruct.ReadAsBoolean('Start', False);
    FDelta := AParserStruct.ReadAsBoolean('Delta', False);
  end;
end;

procedure TXRiverKeyPoint.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    inherited SaveToStruct(AParserStruct);
    AParserStruct.WriteAsBoolean('Start', FStart);
    AParserStruct.WriteAsBoolean('Delta', FDelta);
  end;
end;

destructor TXRiverKeyPointsList.Destroy; {@0095A148}
begin
end;

function TXRiverKeyPointsList.GetRiverKeyPoint(Index: Integer): TXRiverKeyPoint;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXRiverKeyPoint(GetTrackNode(Index))
  else
    Result := nil;
end;

function TXRiverKeyPointsList.AddRiverKeyPoint: TXRiverKeyPoint;
begin
  Result := TXRiverKeyPoint.Create;
  Add(Result);
  Result.FName := 'KeyPoint' + IntToStr(Count - 1);
end;

procedure TXRiverKeyPointsList.LoadFromFile(S: string);
var
  Stream: TStream;
begin
  if FileStreamExists(S) then
  begin
    Stream := CreateFileStream(S);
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
  Struct, Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Clean;
  Struct := Parser.GetSection(0);
  Struct := Struct.GetChild('RiverKeyPoints');
  if Struct <> nil then
    for I := 0 to Struct.GetCount - 1 do
    begin
      Node := Struct.GetChildByIndex(I);
      AddRiverKeyPoint.LoadFromStruct(Node);
    end;
  Parser.Free;
  FindNeighbourNodesByNames;
end;

procedure TXRiverKeyPointsList.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXRiverKeyPointsList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct, Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Struct := Parser.AddSection(nil, '', '', '');
    Struct := Struct.AddChild('RiverKeyPoints');
    for I := 0 to Count - 1 do
    begin
      Node := Struct.AddChild('*');
      GetRiverKeyPoint(I).SaveToStruct(Node);
    end;
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

function TXTrackNodeList.GetIndexByName(const S: string): Integer;
begin
end;

procedure TXTrackNodeList.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXTrackNodeList.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXTrackNodeList.DeleteRepeatIngTrackNodes;
begin
end;

function TXTrackNodeList.GetNormalPathBetweenTrackNodes(Index, Index2: Integer; AObject: TObject; AValue: TAffineVectorList): Boolean;
begin
end;

function TXTrackNodeList.GetPointsPath(const V, V2: TAffineVector): Boolean;
begin
end;

procedure TXTrackNodeList.CopyTrackPointSTOGameObject(AObject: TObject; Value: Boolean);
begin
end;

procedure TXTrackNodeSet.LoadFromBinStream(Stream: TStream);
begin
end;

end.
