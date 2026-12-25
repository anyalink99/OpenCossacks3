unit XTerrainBorders;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWGeometry, OSWTexture, OSWScene, OSWGraph, XTerrainData, XTerrainDataLite;

type
  TXTerrainBorders = class;

  { InstanceSize 352 }
  TXTerrainBorders = class(TOSWSceneObject)
  public
    Grids: array[0..7] of TXTerrainDataLite; // +A8
    FFields: array[0..7] of TOSWSceneObject; // +C8
    Dirty: array[0..7] of Byte; // +E8
    FEdgesReady: Boolean; // +F0
    Framebuffers: array[0..7] of TOSWFBOHandle; // +F4
    FTerrain: TOSWCameraInvariantObject; // +114
    FBorderSize: Single; // +118
    FSamplingStep: Single; // +11C
    FUseDisplayLists: Boolean; // +120
    DisplayLists: array[0..11] of TOSWListHandle; // +124
    FPolygonFactor: Single; // +154
    FPolygonUnits: Single; // +158
    FEnabled: Boolean; // +15C
    procedure CreateTerrainData; // @008EA098
    procedure DestroyTerrainData; // @008EABD8
    procedure SetWidth(Value: Single);
    procedure SetStep(Value: Single); // @008EACF8
    procedure SetEnabled(Value: Boolean); // @008EAD20
    procedure CreateFBO;
    procedure DestroyFBO; // @008EAE70
    constructor Create(AOwner: TComponent); override; // @008EAEE0
    destructor Destroy; override; // @008EAF54
    procedure SetWidthStep(Value, NewStep: Single); // @008EAF80
    procedure ResetTileData(Value: Byte); // @008EAFAC
    procedure ResetRandomHeight;
    procedure ColorTerrain(B1, B2: Byte; AValue, AValue2: Single; const AValue3: TVector; B3, B4: Byte; AValue4: Single); // @008EB090
    procedure PaintTerrain(var Value: Single; Value2: Single; const ATerrainBrush: TXTerrainBrush; Value3: Boolean); // @008EB4F0
    procedure RaiseTerrain(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); // @008EB8EC
    procedure LowerTerrain(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); // @008EBB74
    procedure Plateau(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Reproduce: Boolean); // @008EBDFC
    procedure Smooth(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte); // @008EC08C
    procedure RandomHeight(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); // @008EC2FC
    procedure ReInitBorders; // @008EC584
    procedure ReInitData; // @008EC598
    procedure ReInithf; // @008EC6D0
    procedure NormalizeTerrainData; // @008ED388
    procedure PrepareMaterial(AMaterial: TOSWMaterial); // @008ED640
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @008EE8E4
    procedure DoRenderPrepare(var P1: TRenderContextInfo); // @008F4648
    procedure LtOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008F9EE0
    procedure MtonGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008F9FF8
    procedure RtOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008FA110
    procedure LMonGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008FA228
    procedure RMonGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008FA340
    procedure LbOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008FA458
    procedure MbOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008FA570
    procedure RbOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @008FA688
    procedure LtChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA7A0
    procedure MtChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA7E0
    procedure RtChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA820
    procedure LmChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA860
    procedure RmChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA8A0
    procedure LbChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA8E0
    procedure MbChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA920
    procedure RbChangeTerrainDataQuad(P0, P1, P2, P3: Integer); // @008FA960
    function GetGLFBOSupport: Boolean;
    procedure LtPrepareImage(var AObject: TObject; Target: Cardinal); // @008FA9A0
    procedure MtPrepareImage(var AObject: TObject; Target: Cardinal); // @008FAA3C
    procedure RtPrepareImage(var AObject: TObject; AValue: Cardinal); // @008FAAD8
    procedure LmPrepareImage(var AObject: TObject; AValue: Cardinal); // @008FAB74
    procedure RmPrepareImage(var AObject: TObject; AValue: Cardinal); // @008FAC10
    procedure LbPrepareImage(var AObject: TObject; Target: Cardinal); // @008FACAC
    procedure MbPrepareImage(var AObject: TObject; AValue: Cardinal); // @008FAD48
    procedure RbPrepareImage(var AObject: TObject; Target: Cardinal); // @008FADE4
    function GetColorMode: THeightFieldColorMode; // @008FAE80
    function GetTriangleCount(ATerrainDataLite: TXTerrainDataLite): Integer; // @008FAE9C
    function GetBoundingSphereRadius(ATerrainDataLite: TXTerrainDataLite): Single; // @008FAEC8
    procedure LoadFromStream(Stream: TStream; Legacy: Boolean); // @008FAF04
    procedure SaveToStream(Stream: TStream); // @008FAFD4
    procedure NormalizeHeightData; overload; // @008FB06C
    procedure NormalizeHeightData(P1: TXTerrainDataLite); overload; // @008FB0DC
    procedure UpdateTerrainData; // @008FB2F4
    property ColorMode: THeightFieldColorMode read GetColorMode; // ?
    property TriangleCount[ATerrainDataLite: TXTerrainDataLite]: Integer read GetTriangleCount; // ?
    property BoundingSphereRadius[ATerrainDataLite: TXTerrainDataLite]: Single read GetBoundingSphereRadius; // ?
    property BorderSize: Single read FBorderSize write FBorderSize;
    property EdgesReady: Boolean read FEdgesReady write FEdgesReady; // ?
    property Enabled: Boolean read FEnabled write SetEnabled;
    property PolygonFactor: Single read FPolygonFactor write FPolygonFactor;
    property PolygonUnits: Single read FPolygonUnits write FPolygonUnits;
    property SamplingStep: Single read FSamplingStep write SetStep;
    property Terrain: TOSWCameraInvariantObject read FTerrain write FTerrain;
    property UseDisplayLists: Boolean read FUseDisplayLists write FUseDisplayLists;
    property Width: Single read FBorderSize write SetWidth; // ?
    property Step: Single read FSamplingStep write SetStep; // ?
  end;


implementation

procedure TXTerrainBorders.CreateTerrainData; {@008EA098}
begin
end;

procedure TXTerrainBorders.DestroyTerrainData; {@008EABD8}
begin
end;

procedure TXTerrainBorders.SetWidth(Value: Single);
begin
  if FBorderSize <> Value then
  begin
    FBorderSize := Value;
    ReinitHF;
    ReinitData;
  end;
end;

procedure TXTerrainBorders.SetStep(Value: Single); {@008EACF8}
begin
end;

procedure TXTerrainBorders.SetEnabled(Value: Boolean); {@008EAD20}
begin
end;

procedure TXTerrainBorders.CreateFBO;
begin
end;

procedure TXTerrainBorders.DestroyFBO; {@008EAE70}
begin
end;

constructor TXTerrainBorders.Create(AOwner: TComponent); {@008EAEE0}
begin
end;

destructor TXTerrainBorders.Destroy; {@008EAF54}
begin
end;

procedure TXTerrainBorders.SetWidthStep(Value, NewStep: Single); {@008EAF80}
begin
end;

procedure TXTerrainBorders.ResetTileData(Value: Byte); {@008EAFAC}
begin
end;

procedure TXTerrainBorders.ResetRandomHeight;
begin
  if FTerrain <> nil then
  begin
    Grids[0].ResetRandomHeight;
    Grids[2].ResetRandomHeight;
    Grids[7].ResetRandomHeight;
    Grids[5].ResetRandomHeight;
    Grids[1].ResetRandomHeight;
    Grids[6].ResetRandomHeight;
    Grids[3].ResetRandomHeight;
    Grids[4].ResetRandomHeight;
  end;
end;

procedure TXTerrainBorders.ColorTerrain(B1, B2: Byte; AValue, AValue2: Single; const AValue3: TVector; B3, B4: Byte; AValue4: Single); {@008EB090}
begin
end;

procedure TXTerrainBorders.PaintTerrain(var Value: Single; Value2: Single; const ATerrainBrush: TXTerrainBrush; Value3: Boolean); {@008EB4F0}
begin
end;

procedure TXTerrainBorders.RaiseTerrain(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); {@008EB8EC}
begin
end;

procedure TXTerrainBorders.LowerTerrain(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); {@008EBB74}
begin
end;

procedure TXTerrainBorders.Plateau(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Reproduce: Boolean); {@008EBDFC}
begin
end;

procedure TXTerrainBorders.Smooth(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte); {@008EC08C}
begin
end;

procedure TXTerrainBorders.RandomHeight(Index, Index2: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); {@008EC2FC}
begin
end;

procedure TXTerrainBorders.ReInitBorders; {@008EC584}
begin
end;

procedure TXTerrainBorders.ReInitData; {@008EC598}
begin
end;

procedure TXTerrainBorders.ReInithf; {@008EC6D0}
begin
end;

procedure TXTerrainBorders.NormalizeTerrainData; {@008ED388}
begin
end;

procedure TXTerrainBorders.PrepareMaterial(AMaterial: TOSWMaterial); {@008ED640}
begin
end;

procedure TXTerrainBorders.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@008EE8E4}
begin
end;

procedure TXTerrainBorders.DoRenderPrepare(var P1: TRenderContextInfo); {@008F4648}
begin
end;

procedure TXTerrainBorders.LtOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008F9EE0}
begin
end;

procedure TXTerrainBorders.MtonGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008F9FF8}
begin
end;

procedure TXTerrainBorders.RtOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008FA110}
begin
end;

procedure TXTerrainBorders.LMonGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008FA228}
begin
end;

procedure TXTerrainBorders.RMonGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008FA340}
begin
end;

procedure TXTerrainBorders.LbOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008FA458}
begin
end;

procedure TXTerrainBorders.MbOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008FA570}
begin
end;

procedure TXTerrainBorders.RbOnGetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@008FA688}
begin
end;

procedure TXTerrainBorders.LtChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA7A0}
begin
end;

procedure TXTerrainBorders.MtChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA7E0}
begin
end;

procedure TXTerrainBorders.RtChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA820}
begin
end;

procedure TXTerrainBorders.LmChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA860}
begin
end;

procedure TXTerrainBorders.RmChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA8A0}
begin
end;

procedure TXTerrainBorders.LbChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA8E0}
begin
end;

procedure TXTerrainBorders.MbChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA920}
begin
end;

procedure TXTerrainBorders.RbChangeTerrainDataQuad(P0, P1, P2, P3: Integer); {@008FA960}
begin
end;

function TXTerrainBorders.GetGLFBOSupport: Boolean;
begin
end;

procedure TXTerrainBorders.LtPrepareImage(var AObject: TObject; Target: Cardinal); {@008FA9A0}
begin
end;

procedure TXTerrainBorders.MtPrepareImage(var AObject: TObject; Target: Cardinal); {@008FAA3C}
begin
end;

procedure TXTerrainBorders.RtPrepareImage(var AObject: TObject; AValue: Cardinal); {@008FAAD8}
begin
end;

procedure TXTerrainBorders.LmPrepareImage(var AObject: TObject; AValue: Cardinal); {@008FAB74}
begin
end;

procedure TXTerrainBorders.RmPrepareImage(var AObject: TObject; AValue: Cardinal); {@008FAC10}
begin
end;

procedure TXTerrainBorders.LbPrepareImage(var AObject: TObject; Target: Cardinal); {@008FACAC}
begin
end;

procedure TXTerrainBorders.MbPrepareImage(var AObject: TObject; AValue: Cardinal); {@008FAD48}
begin
end;

procedure TXTerrainBorders.RbPrepareImage(var AObject: TObject; Target: Cardinal); {@008FADE4}
begin
end;

function TXTerrainBorders.GetColorMode: THeightFieldColorMode; {@008FAE80}
begin
end;

function TXTerrainBorders.GetTriangleCount(ATerrainDataLite: TXTerrainDataLite): Integer; {@008FAE9C}
begin
end;

function TXTerrainBorders.GetBoundingSphereRadius(ATerrainDataLite: TXTerrainDataLite): Single; {@008FAEC8}
begin
end;

procedure TXTerrainBorders.LoadFromStream(Stream: TStream; Legacy: Boolean); {@008FAF04}
begin
end;

procedure TXTerrainBorders.SaveToStream(Stream: TStream); {@008FAFD4}
begin
end;

procedure TXTerrainBorders.NormalizeHeightData; {@008FB06C}
begin
end;

procedure TXTerrainBorders.NormalizeHeightData(P1: TXTerrainDataLite); {@008FB0DC}
begin
end;

procedure TXTerrainBorders.UpdateTerrainData; {@008FB2F4}
begin
end;

end.
