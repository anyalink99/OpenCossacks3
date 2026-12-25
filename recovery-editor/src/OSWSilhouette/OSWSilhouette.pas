unit OSWSilhouette;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWVectorLists;

type
  TOSWSilhouette = class;
  TBaseConnectivity = class;
  TConnectivity = class;
  TOSWSilhouetteStyle = (ssOmni, ssParallel);
  TOSWSilhouetteParameters = record
    SeenFrom: TAffineVector;
    LightDirection: TAffineVector;
    Style: TOSWSilhouetteStyle;
    CappingRequired: Boolean;
  end;

  { InstanceSize 44 }
  TOSWSilhouette = class(TObject)
  public
    FVertices: TVectorList; // +4
    FIndices: TIntegerList; // +8
    FCapIndices: TIntegerList; // +C
    Parameters: array[0..6] of Integer; // +10
    constructor Create; virtual; // @004D6F94
    destructor Destroy; override; // @004D6FF8
    procedure SetIndices(Value: TIntegerList);
    procedure SetCapIndices(Value: TIntegerList);
    procedure SetVertices(Value: TVectorList);
    procedure Flush; // @004D7038
    procedure Clear;
    procedure EXTruDEVerticesToInfInity(const V: TAffineVector);
    procedure AddEdgeToSilhouette(const V, V2: TAffineVector; Value: Boolean);
    procedure AddIndexedEdgeToSilhouette(Index, Index2: Integer);
    procedure AddCapToSilhouette(const V, V2, V3: TAffineVector; Value: Boolean);
    procedure AddIndexedCapToSilhouette(Index, Index2, Index3: Integer);
    property CapIndices: TIntegerList read FCapIndices write FCapIndices;
    property Indices: TIntegerList read FIndices write FIndices;
    property Vertices: TVectorList read FVertices write FVertices;
  end;

  { InstanceSize 8 }
  TBaseConnectivity = class(TObject)
  public
    FPrecomputeFaceNormal: Boolean; // +4
    function GetEdgeCount: Integer; virtual; // @004D7084
    function GetFaceCount: Integer; virtual; // @004D7088
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters; var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); virtual; // @004D707C
    constructor Create(PrecomputeFaceNormal: Boolean); virtual; // @004D7058
    property EdgeCount: Integer read GetEdgeCount; // ?
    property FaceCount: Integer read GetFaceCount; // ?
    property PrecomputeFaceNormal: Boolean read FPrecomputeFaceNormal write FPrecomputeFaceNormal; // ?
  end;

  { InstanceSize 36 }
  TConnectivity = class(TBaseConnectivity)
  public
    FEdgeVertices: TIntegerList; // +8
    FEdgeFaces: TIntegerList; // +C
    FFaceVisible: TByteList; // +10
    FFaceVertexIndex: TIntegerList; // +14
    FFaceNormal: TAffineVectorList; // +18
    FVertexMemory: TIntegerList; // +1C
    FVertices: TAffineVectorList; // +20
    constructor Create(PrecomputeFaceNormal: Boolean); override; // @004D708C
    destructor Destroy; override; // @004D7130
    procedure Clear; virtual; // @004D7198
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters; var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); override; // @004D71DC
    function GetEdgeCount: Integer; override; // @004D744C
    function GetFaceCount: Integer; override; // @004D745C
    function ReuseOrFindVertexID(const SeenFrom: TAffineVector; ASilhouette: TOSWSilhouette; Index: Integer): Integer; // @004D7464
    function AddIndexedEdge(Index0, Index1, FaceID: Integer): Integer; // @004D74E4
    function AddIndexedFace(Index0, Index1, Index2: Integer): Integer; // @004D757C
    function AddFace(const V, V2, V3: TAffineVector): Integer;
    function AddQuad(const Vertex0, Vertex1, Vertex2, Vertex3: TAffineVector): Integer;
    property EdgeFaces: TIntegerList read FEdgeFaces write FEdgeFaces; // ?
    property EdgeVertices: TIntegerList read FEdgeVertices write FEdgeVertices; // ?
    property FaceNormal: TAffineVectorList read FFaceNormal write FFaceNormal; // ?
    property FaceVertexIndex: TIntegerList read FFaceVertexIndex write FFaceVertexIndex; // ?
    property FaceVisible: TByteList read FFaceVisible write FFaceVisible; // ?
    property VertexMemory: TIntegerList read FVertexMemory write FVertexMemory; // ?
    property Vertices: TAffineVectorList read FVertices write FVertices; // ?
  end;


implementation

constructor TOSWSilhouette.Create; {@004D6F94}
begin
end;

destructor TOSWSilhouette.Destroy; {@004D6FF8}
begin
end;

procedure TOSWSilhouette.SetIndices(Value: TIntegerList);
begin
end;

procedure TOSWSilhouette.SetCapIndices(Value: TIntegerList);
begin
end;

procedure TOSWSilhouette.SetVertices(Value: TVectorList);
begin
end;

procedure TOSWSilhouette.Flush; {@004D7038}
begin
end;

procedure TOSWSilhouette.Clear;
begin
end;

procedure TOSWSilhouette.EXTruDEVerticesToInfInity(const V: TAffineVector);
begin
end;

procedure TOSWSilhouette.AddEdgeToSilhouette(const V, V2: TAffineVector; Value: Boolean);
begin
end;

procedure TOSWSilhouette.AddIndexedEdgeToSilhouette(Index, Index2: Integer);
begin
end;

procedure TOSWSilhouette.AddCapToSilhouette(const V, V2, V3: TAffineVector; Value: Boolean);
begin
end;

procedure TOSWSilhouette.AddIndexedCapToSilhouette(Index, Index2, Index3: Integer);
begin
end;

function TBaseConnectivity.GetEdgeCount: Integer; {@004D7084}
begin
end;

function TBaseConnectivity.GetFaceCount: Integer; {@004D7088}
begin
end;

procedure TBaseConnectivity.CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters; var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); {@004D707C}
begin
end;

constructor TBaseConnectivity.Create(PrecomputeFaceNormal: Boolean); {@004D7058}
begin
end;

constructor TConnectivity.Create(PrecomputeFaceNormal: Boolean); {@004D708C}
begin
end;

destructor TConnectivity.Destroy; {@004D7130}
begin
end;

procedure TConnectivity.Clear; {@004D7198}
begin
end;

procedure TConnectivity.CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters; var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); {@004D71DC}
begin
end;

function TConnectivity.GetEdgeCount: Integer; {@004D744C}
begin
end;

function TConnectivity.GetFaceCount: Integer; {@004D745C}
begin
end;

function TConnectivity.ReuseOrFindVertexID(const SeenFrom: TAffineVector; ASilhouette: TOSWSilhouette; Index: Integer): Integer; {@004D7464}
begin
end;

function TConnectivity.AddIndexedEdge(Index0, Index1, FaceID: Integer): Integer; {@004D74E4}
begin
end;

function TConnectivity.AddIndexedFace(Index0, Index1, Index2: Integer): Integer; {@004D757C}
begin
end;

function TConnectivity.AddFace(const V, V2, V3: TAffineVector): Integer;
begin
end;

function TConnectivity.AddQuad(const Vertex0, Vertex1, Vertex2, Vertex3: TAffineVector): Integer;
var
  Index0, Index1, Index2, Index3: Integer;
begin
  Index0 := FVertices.FindOrAdd(Vertex0);
  Index1 := FVertices.FindOrAdd(Vertex1);
  Index2 := FVertices.FindOrAdd(Vertex2);
  Index3 := FVertices.FindOrAdd(Vertex3);
  Result := AddIndexedFace(Index0, Index1, Index2);
  AddIndexedFace(Index2, Index3, Index0);
end;

end.
