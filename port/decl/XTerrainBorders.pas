unit XTerrainBorders;
{$I oc3.inc}

{ Batch 3 (Niotid): declared layout of TXTerrainBorders (RTTI unit XTerrainBorders); methods stay native. }

interface

uses OSWContext, OSWScene, XTerrainDataLite;

type
  TXTerrainBorders = class(TOSWSceneObject)
  private
    FGrids: array[0..7] of TXTerrainDataLite;    { A8 }
    FFields: array[0..7] of TOSWSceneObject;     { C8 TOSWHeightField }
    FDirty: array[0..7] of Byte;                 { E8 }
    FEdgesReady: Boolean;                        { F0 }
    FFramebuffers: array[0..7] of TOSWFBOHandle; { F4 }
    FTerrain: TOSWCameraInvariantObject;         { 114 TXTerrain }
    FBorderSize: Single;                         { 118 }
    FSamplingStep: Single;                       { 11C }
    FUseDisplayLists: Boolean;                   { 120 }
    FDisplayLists: array[0..11] of TOSWListHandle; { 124 }
    FPolygonFactor: Single;                      { 154 }
    FPolygonUnits: Single;                       { 158 }
    FEnabled: Boolean;                           { 15C }
  end;

implementation

end.
