unit OSWParticleFX;
{$I oc3.inc}

{ Classes of the native unit OSWParticleFX declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  GLScene fork classes of their unit (RTTI unit name): the fields their installed code evidences, named as the
  GLScene source of those routines (accepted layers) or the native published property of a child class names them and
  after the role that code gives each field (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWCadencer, OSWPersistentClasses, OSWTexture, OSWMisc, OSWScene, OSWVectorTypes;

type
  { Twenty-second route (class-metadata-witness-22, META16), fourth batch: GLScene TGLPFXLifeColor; own fields
    named by its published field accessors and, between them, after the GLScene fields of the same role (installed
    code in declarations.json). }
  TPFXLifeColor = class(TCollectionItem)
  private
    FColorInner: TOSWColor;                      { 0C }
    FColorOuter: TOSWColor;                      { 10 }
    FLifeTime: Single;                           { 14 }
    FInvLifeTime: Single;                        { 18 }
    FInvIntervalRatio: Single;                   { 1C }
    FSizeScale: Single;                          { 20 }
    FDoScale: Boolean;                           { 24 }
    FDoRotate: Boolean;                          { 25 }
    FRotateAngle: Single;                        { 28 }
    procedure dep_0088C11C(Value: TOSWColor);
    procedure dep_0088C128(Value: TOSWColor);
    procedure dep_0088C134(Value: Single);
    procedure dep_0088C178(Value: Single);
    procedure dep_0088C1A8(Value: Single);
  published
    property ColorInner: TOSWColor read FColorInner write dep_0088C11C;
    property ColorOuter: TOSWColor read FColorOuter write dep_0088C128;
    property LifeTime: Single read FLifeTime write dep_0088C134;
    property SizeScale: Single read FSizeScale write dep_0088C178;
    property RotateAngle: Single read FRotateAngle write dep_0088C1A8;
  end;

  TOSWParticleList = class(TPersistentObject)
  private
    FOwner: TOSWCadencedComponent;               { 08 TOSWParticleFXManager }
    FItemList: TPersistentObjectList;            { 0C }
    FDirectList: Pointer;                        { 10 }
  end;

const
  cPFXNbRegions = 128;

type
  { the depth sort accuracy (native TypeInfo 0x88791C, EnumUnitName OSWParticleFX) }
  TPFXSortAccuracy = (saLow, saOneTenth, saOneThird, saOneHalf, saHigh);

  { GLScene GLParticleFX: the depth regions of the renderer. The fork packs the record (the renderer's region array
    starts at +$BD); particleRef / particleOrder point to the particle reference / order arrays (stride 8 / 4). }
  TPFXRegion = packed record
    count, capacity: Integer;
    particleRef: Pointer;
    particleOrder: Pointer;
  end;

  { Thirty-seventh route (class-metadata-witness-37, CORE14): the particle effect renderer (GLScene
    TGLParticleFXRenderer; +$A4 aligns FLastSortTime, the regions are packed). }
  TOSWParticleFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TList;                         { A0 }
    FLastSortTime: Double;                       { A8 }
    FLastParticleCount: Integer;                 { B0 }
    FZWrite: Boolean;                            { B4 }
    FZTest: Boolean;                             { B5 }
    FZCull: Boolean;                             { B6 }
    FZSortAccuracy: TPFXSortAccuracy;            { B7 }
    FZMaxDistance: Single;                       { B8 }
    FBlendingMode: TBlendingMode;                { BC }
    FRegions: array[0..cPFXNbRegions - 1] of TPFXRegion; { BD }
    function dep_00889CF8: Boolean;
  published
    property ZWrite: Boolean read FZWrite write FZWrite default False;
    property ZTest: Boolean read FZTest write FZTest default True;
    property ZCull: Boolean read FZCull write FZCull default True;
    property ZSortAccuracy: TPFXSortAccuracy read FZSortAccuracy write FZSortAccuracy default saHigh;
    property ZMaxDistance: Single read FZMaxDistance write FZMaxDistance stored dep_00889CF8;
    property BlendingMode: TBlendingMode read FBlendingMode write FBlendingMode default bmAdditive;
    property Visible;
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TOSWParticle = class(TPersistentObject)
  private
    ID: Integer; { 08 }
    Tag: Integer; { 0C }
    Manager: TOSWCadencedComponent; { 10 }
    Position: TAffineVector; { 14 }
    Velocity: TAffineVector; { 20 }
    Rotation: Single; { 2C }
    CreationTime: Double; { 30 }
    EffectScale: Single; { 38 }
  end;


implementation

function TOSWParticleFXRenderer.dep_00889CF8: Boolean; begin Result := True; end;

procedure TPFXLifeColor.dep_0088C11C(Value: TOSWColor); begin end;
procedure TPFXLifeColor.dep_0088C128(Value: TOSWColor); begin end;
procedure TPFXLifeColor.dep_0088C134(Value: Single); begin end;
procedure TPFXLifeColor.dep_0088C178(Value: Single); begin end;
procedure TPFXLifeColor.dep_0088C1A8(Value: Single); begin end;

end.
