unit XSkyDome;

{ TXSkyDomeBand of the native unit XSkyDome (unit name from its own class TypeInfo 0x58BCA8, owner decisions Q-META10-1 and
  Q-META11-1), declared by the fourteenth class witness route (class-metadata-witness-14): one colour band of the sky dome. Every own
  field is published in that record; the fields carry the property names with the F prefix and their
  PropTypes. The class is $M- (vmtTypeInfo = nil): the properties themselves and the methods are outside
  this description. }

interface

uses Classes, OSWTexture, OSWScene, OSWMisc, XColorTable, XDateTimeManager, XStars;

type
  TXSkyDomeBand = class(TObject)
  private
    FStartAngle: Single;                       { 04 }
    FStopAngle: Single;                        { 08 }
    FStartColor: TOSWColor;                    { 0C }
    FStopColor: TOSWColor;                     { 10 }
    FSlices: Integer;                          { 14 }
    FStacks: Integer;                          { 18 }
    FStartAngleUV: Single;                     { 1C }
    FStopAngleUV: Single;                      { 20 }
  end;

  { Eighty-third route (FREE20): the sky dome scene object (bands, colour table, stars, blend material); published
    fields only. }
  TXSkyDome = class(TOSWCameraInvariantObject)
  private
    FVisible: Boolean;                           { B0 }
    FActive: Boolean;                            { B1 }
    FUpSkyDomeBand: TXSkyDomeBand;               { B4 }
    FDownSkyDomeBand: TXSkyDomeBand;             { B8 }
    FDateTimeManager: TXDateTimeManager;         { BC }
    FColorTableInterface: TXColorTableInterface; { C0 }
    FStars: TXStars;                             { C4 }
    FFileName: String;                           { C8 }
    FMaterialLibraryFileName: String;            { CC }
    FScaleFactor: TOSWCoordinates;               { D0 }
    FBlendLibMaterial: TOSWLibMaterial;          { D4 }
    FBlendAlpha: Single;                         { D8 }
    FBlendMode: Boolean;                         { DC }
    FFocalLength: Single;                        { E0 }
    FSceneScaleX: Single;                        { E4 }
    FSceneScaleY: Single;                        { E8 }
    procedure dep_0058DE24(Value: TXSkyDomeBand);
    procedure dep_0058DE30(Value: TXSkyDomeBand);
    procedure dep_0058DE3C(Value: TXDateTimeManager);
    procedure dep_0058DE50(Value: TXColorTableInterface);
  published
    property Visible: Boolean read FVisible write FVisible;
    property Active: Boolean read FActive write FActive;
    property UpSkyDomeBand: TXSkyDomeBand read FUpSkyDomeBand write dep_0058DE24;
    property DownSkyDomeBand: TXSkyDomeBand read FDownSkyDomeBand write dep_0058DE30;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write dep_0058DE3C;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write dep_0058DE50;
    property Stars: TXStars read FStars;
    property FileName: String read FFileName;
    property MaterialLibraryFileName: String read FMaterialLibraryFileName;
    property ScaleFactor: TOSWCoordinates read FScaleFactor;
    property BlendLibMaterial: TOSWLibMaterial read FBlendLibMaterial write FBlendLibMaterial;
    property BlendAlpha: Single read FBlendAlpha write FBlendAlpha;
    property BlendMode: Boolean read FBlendMode write FBlendMode;
    property FocalLength: Single read FFocalLength write FFocalLength;
    property SceneScaleX: Single read FSceneScaleX write FSceneScaleX;
    property SceneScaleY: Single read FSceneScaleY write FSceneScaleY;
  end;

implementation

procedure TXSkyDome.dep_0058DE24(Value: TXSkyDomeBand); begin end;
procedure TXSkyDome.dep_0058DE30(Value: TXSkyDomeBand); begin end;
procedure TXSkyDome.dep_0058DE3C(Value: TXDateTimeManager); begin end;
procedure TXSkyDome.dep_0058DE50(Value: TXColorTableInterface); begin end;

end.
