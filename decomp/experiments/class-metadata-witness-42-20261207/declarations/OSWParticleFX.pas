unit OSWParticleFX;

{ Classes of the native unit OSWParticleFX declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  GLScene fork classes of their unit (RTTI unit name): the fields their installed code evidences, named as the
  GLScene source of those routines (accepted layers) or the native published property of a child class names them and
  after the role that code gives each field (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWCadencer, OSWPersistentClasses, OSWTexture;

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
    FOwner: TOSWCustomCadencedComponent;         { 08 TOSWParticleFXManager }
    FItemList: TPersistentObjectList;            { 0C }
    FDirectList: Pointer;                        { 10 }
  end;

implementation

procedure TPFXLifeColor.dep_0088C11C(Value: TOSWColor); begin end;
procedure TPFXLifeColor.dep_0088C128(Value: TOSWColor); begin end;
procedure TPFXLifeColor.dep_0088C134(Value: Single); begin end;
procedure TPFXLifeColor.dep_0088C178(Value: Single); begin end;
procedure TPFXLifeColor.dep_0088C1A8(Value: Single); begin end;

end.
