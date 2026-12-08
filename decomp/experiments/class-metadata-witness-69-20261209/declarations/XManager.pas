unit XManager;

{ The edit manager of the native unit XManager (detached class TypeInfo 0x73BC30), declared by the sixtieth class
  witness route (class-metadata-witness-60, ANON17) with the layout of the accepted XManager revision
  (pascal-game-template-bodies-XManager-20261208). Only the layout is described: the methods stay native. }

{$O+}{$R-}{$Q-}{$B-}{$A8}

interface

uses Classes, OSWVectorTypes, OSWPersistentClasses, XBrush, XTerrain;

type
  TXEventGameObject = record
    Brush: TXBrushGameObject;    { +00 (TXEditManager +$6C) }
    F34: Single;                 { +34 fstp/push }
    F38: Single;                 { +38 fstp/push }
    F3C: TVector;                { +3C lea, Singles at +0/+8 (fsubr) }
  end;

  TXEventDecalPaint = record
    F00: Single;                 { copy of the project's Single +$C4 }
    F04: Single;
    F08: String;
    F0C: Integer;                { +0C..+14 copies of TXBrushDecalPaint +$04..+$0C; type from access width; no stronger evidence }
    F10: Integer;
    F14: Integer;
  end;

  TXEventPatternPaint = record
    F00: Single;                 { push / fsubr }
    F04: Single;
    F08: String;
  end;

  { +$150 and +$1B8: byte +0/+1, a vector by reference at +4 (its Single +$10 read by fmul) }
  TXEditPoint = record
    F00: Byte;
    F01: Byte;
    F04: TVector;
  end;

  TXEditCommands = set of 0..31;  { +$08: pending command bits (bt/bts/btr with a register index, whole dword stores) }

  TXEditManagerEvent = procedure(Sender: TObject; Kind: Byte) of object;   { +$1D8: called with Self and cl = 2 / 3 }

  TXEditManager = class(TObject)
  private
    FOwner: TObject;                     { 04 identifier not evidenced; role from code }
    FCommands: TXEditCommands;           { 08 identifier not evidenced; role from code }
    FMode: Byte;                         { 0C identifier not evidenced; role from code }
    FSelStartX: Integer;                 { 10 identifier not evidenced; role from code }
    FSelStartY: Integer;                 { 14 identifier not evidenced; role from code }
    FSelEndX: Integer;                   { 18 identifier not evidenced; role from code }
    FSelEndY: Integer;                   { 1C identifier not evidenced; role from code }
    FVector20: TAffineVector;            { 20 identifier not evidenced; role from code }
    FVector2C: TAffineVector;            { 2C identifier not evidenced; role from code }
    FSelStartPos: TAffineVector;         { 38 identifier not evidenced; role from code }
    FSelEndPos: TAffineVector;           { 44 identifier not evidenced; role from code }
    FSelState: Byte;                     { 50 identifier not evidenced; role from code }
    FCameraPos: TAffineVector;           { 54 identifier not evidenced; role from code }
    FCameraZoom: Single;                 { 60 identifier not evidenced; role from code }
    FCameraPanX: Single;                 { 64 identifier not evidenced; role from code }
    FCameraPanY: Single;                 { 68 identifier not evidenced; role from code }
    FPlaceObject: TXEventGameObject;     { 6C identifier not evidenced; role from code }
    FCellX: Single;                      { B8 identifier not evidenced; role from code }
    FCellZ: Single;                      { BC identifier not evidenced; role from code }
    FCell: TXTerrainCellInfo;            { C0 identifier not evidenced; role from code }
    FCellOption: Byte;                   { D4 identifier not evidenced; role from code }
    FCellOnce: Boolean;                  { D5 identifier not evidenced; role from code }
    FUnknownD6: Word;                    { D6 no access in any build; type not evidenced; owner decision 2026-12-07 }
    FHeightTool: Byte;                   { D8 identifier not evidenced; role from code }
    FHeightX: Integer;                   { DC identifier not evidenced; role from code }
    FHeightY: Integer;                   { E0 identifier not evidenced; role from code }
    FHeightRound: Boolean;               { E4 identifier not evidenced; role from code }
    FHeightBrushSize: Integer;           { E8 identifier not evidenced; role from code }
    FHeightDelta: Single;                { EC identifier not evidenced; role from code }
    FHeightReproduce: Boolean;           { F0 identifier not evidenced; role from code }
    FWorldX: Single;                     { F4 identifier not evidenced; role from code }
    FWorldZ: Single;                     { F8 identifier not evidenced; role from code }
    FWorldId: Integer;                   { FC identifier not evidenced; role from code }
    FWorldRadius: Single;                { 100 identifier not evidenced; role from code }
    FWorldRound: Boolean;                { 104 identifier not evidenced; role from code }
    FMaskX: Single;                      { 108 identifier not evidenced; role from code }
    FMaskZ: Single;                      { 10C identifier not evidenced; role from code }
    FMaskRadius: Single;                 { 110 identifier not evidenced; role from code }
    FMaskRound: Boolean;                 { 114 identifier not evidenced; role from code }
    FMaskOption: Byte;                   { 115 identifier not evidenced; role from code }
    FDecalPaint: TXEventDecalPaint;      { 118 identifier not evidenced; role from code }
    FPatternPaint: TXEventPatternPaint;  { 130 identifier not evidenced; role from code }
    FTileX: Single;                      { 13C identifier not evidenced; role from code }
    FTileZ: Single;                      { 140 identifier not evidenced; role from code }
    FTileBrushSize: Integer;             { 144 identifier not evidenced; role from code }
    FTileRound: Boolean;                 { 148 identifier not evidenced; role from code }
    FTileValue: Single;                  { 14C identifier not evidenced; role from code }
    FTilePoint: TXEditPoint;             { 150 identifier not evidenced; role from code }
    FSelection: TObject;                 { 164 identifier not evidenced; role from code }
    FMousePos: TVector;                  { 168 identifier not evidenced; role from code }
    FLastPlacePos: TVector;              { 178 identifier not evidenced; role from code }
    FHeightFirstClick: Boolean;          { 188 identifier not evidenced; role from code }
    FCellFirstClick: Boolean;            { 189 identifier not evidenced; role from code }
    FModified: Byte;                     { 18A identifier not evidenced; role from code }
    FBrushCell: TXTerrainCellInfo;       { 18C identifier not evidenced; role from code }
    FTerrainTool: Byte;                  { 1A0 identifier not evidenced; role from code }
    FBrushDecal: TXBrushDecalPaint;      { 1A4 identifier not evidenced; role from code }
    FBrushPattern: TXBrushPatternPaint;  { 1B4 identifier not evidenced; role from code }
    FBrushPoint: TXEditPoint;            { 1B8 identifier not evidenced; role from code }
    FHeightStep: Single;                 { 1CC identifier not evidenced; role from code }
    FWorldTool: Byte;                    { 1D0 identifier not evidenced; role from code }
    FMaskTool: Byte;                     { 1D1 identifier not evidenced; role from code }
    FSelectAlt: Byte;                    { 1D2 identifier not evidenced; role from code }
    FLastShift: Byte;                    { 1D3 identifier not evidenced; role from code }
    FOnEdit: TXEditManagerEvent;         { 1D8 identifier not evidenced; role from code }
    FPlaceCount: Integer;                { 1E0 identifier not evidenced; role from code }
    FPlaceScatter: Single;               { 1E4 identifier not evidenced; role from code }
    FOnModeEnd: TNotifyEvent;            { 1E8 identifier not evidenced; role from code }
    FDragPick: TXBrushPickInfo;          { 1F0 identifier not evidenced; role from code }
    FDragStartX: Integer;                { 2B4 identifier not evidenced; role from code }
    FDragStartY: Integer;                { 2B8 identifier not evidenced; role from code }
    FDragX: Integer;                     { 2BC identifier not evidenced; role from code }
    FDragY: Integer;                     { 2C0 identifier not evidenced; role from code }
    FDragStartPos: TAffineVector;        { 2C4 identifier not evidenced; role from code }
    FDragPos: TAffineVector;             { 2D0 identifier not evidenced; role from code }
    FDragState: Byte;                    { 2DC identifier not evidenced; role from code }
    FDragOffset: TAffineVector;          { 2E0 identifier not evidenced; role from code }
    FObjectList: TPersistentObjectList;  { 2EC identifier not evidenced; role from code }
  end;

type
  { type stub; layout declared elsewhere or pending (detached TypeInfo unit XManager): no unit declaration (template-bodies harness views only); its layout stays deferred. }
  TXGameManager = class(TObject);


implementation

end.
