unit XManager;

{ Source revision layer (wave 14 ANON17): TXEditManager.Destroy 0x73C2E8 (round 94, game-template-bodies-94,
  GB0073C2E8.TX.Destroy) in the real unit XManager, with TXEditManager's full layout ($2F0, InitTable 0x73BBEC) and
  the unit's managed records in native order (tkRecord TypeInfo 0x73BB24, 0x73BB4C, 0x73BB74).

  Layout evidence: the native accesses of TXEditManager's 47 methods 0x73C290..0x73EF78 on Self (data-flow from the
  constructor and from the project's field +$64; no access from other units found), the InitTable (five managed
  fields +$6C, +$118, +$130, +$1A4, +$1B4), the record TypeInfos and InstanceSize $2F0. Field types follow the access
  widths (coordinator decision 2026-12-08 (A), an extension of the OSWState precedent): an offset with one consistent
  access width gets the simplest type of that width (Integer, Word, Byte; Single where x87 loads/stores use it;
  Boolean only for set-to-1/0-and-tested members) - "type from access width; no stronger evidence". Embedded records
  explain the members of multi-dword blocks (passed by reference or copied whole). The two byte reads of the Integer
  fields +$E8 and +$144 are the compiler's narrowing of the Integer to a Byte argument (the stores are dword stores
  of dword parameters). The span +$D6..+$D7 has no access in any build (owner decision 2026-12-07 (a)).
  Field names are offset names (native names not evidenced), except FOwner (the constructor's owner argument).
  TXGameManager (0x73BCA0, the unit's second class) and the other methods are outside this description. }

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

  TXEditFlags = set of 0..31;    { +$08: bt/bts/btr with a register index, whole dword stores }

  TXEditManagerEvent = procedure(Sender: TObject; Kind: Byte) of object;   { +$1D8: called with Self and cl = 3 }

  TXEditManager = class(TObject)
  private
    FOwner: TObject;                     { 04 }
    FFlags: TXEditFlags;                 { 08 }
    F0C: Byte;                           { 0C byte stores 0/7/8 and compares }
    F10: Integer;                        { 10..34 dword stores/loads; type from access width; no stronger evidence }
    F14: Integer;
    F18: Integer;
    F1C: Integer;
    F20: Integer;
    F24: Integer;
    F28: Integer;
    F2C: Integer;
    F30: Integer;
    F34: Integer;
    F38: TAffineVector;                  { 38 AffineVectorMake result }
    F44: TAffineVector;                  { 44 }
    F50: Byte;                           { 50 byte stores 0/2 }
    F54: TAffineVector;                  { 54 (+58 fstp) }
    F60: TAffineVector;                  { 60 (+64/+68 fld) }
    F6C: TXEventGameObject;              { 6C }
    FB8: Integer;                        { B8, BC: dword stores/pushes; type from access width; no stronger evidence }
    FBC: Integer;
    FC0: TXTerrainCellInfo;              { C0 passed by reference to 0x80EF04 }
    FD4: Byte;                           { D4 byte stores (1 and a byte argument) }
    FD5: Boolean;                        { D5 set to 1, stored from a Boolean argument, tested against 0 }
    FUnknownD6: Word;                    { no access in any build; type not evidenced; owner decision 2026-12-07 }
    FD8: Byte;
    FDC: Integer;                        { DC, E0 type from access width; no stronger evidence }
    FE0: Integer;
    FE4: Byte;
    FE8: Integer;                        { E8 dword store; byte read narrows it to a Byte argument }
    FEC: Single;                         { EC fld }
    FF0: Byte;
    FF4: Integer;                        { F4..FC type from access width; no stronger evidence (FC := 99) }
    FF8: Integer;
    FFC: Integer;
    F100: Single;                        { 100 := 1.0, fld/fmul }
    F104: Boolean;                       { 104 set to 1, tested against 0 }
    F108: Integer;                       { 108, 10C type from access width; no stronger evidence }
    F10C: Integer;
    F110: Single;                        { 110 fld/fmul }
    F114: Byte;
    F115: Byte;
    F118: TXEventDecalPaint;             { 118 }
    F130: TXEventPatternPaint;           { 130 }
    F13C: Integer;                       { 13C, 140 type from access width; no stronger evidence }
    F140: Integer;
    F144: Integer;                       { 144 dword store; byte read narrows it to a Byte argument }
    F148: Byte;
    F14C: Integer;                       { 14C type from access width; no stronger evidence }
    F150: TXEditPoint;                   { 150 }
    F164: TObject;                       { 164 created in the constructor (class cell 0x75DC9C), destroyed here }
    F168: TVector;                       { 168, 178: SetVector / lea }
    F178: TVector;
    F188: Boolean;                       { 188 set to 1/0, tested against 0 }
    F189: Byte;
    F18A: Byte;
    F18C: TXTerrainCellInfo;             { 18C passed to the setter 0x73EE34 (const record) }
    F1A0: Byte;
    F1A4: TXBrushDecalPaint;             { 1A4 }
    F1B4: TXBrushPatternPaint;           { 1B4 }
    F1B8: TXEditPoint;                   { 1B8 }
    F1CC: Single;                        { 1CC := 0.01, fsubr/push }
    F1D0: Byte;                          { 1D0..1D3 byte compares 1..3 / stores }
    F1D1: Byte;
    F1D2: Byte;
    F1D3: Byte;
    F1D8: TXEditManagerEvent;            { 1D8 }
    F1E0: Integer;                       { 1E0 type from access width; no stronger evidence }
    F1E4: Single;                        { 1E4 fld }
    F1E8: TNotifyEvent;                  { 1E8 }
    F1F0: TXBrushPickInfo;               { 1F0 copy of the editor brush's +$14C (rep movsd 49) }
    F2B4: Integer;                       { 2B4..2C0 type from access width; no stronger evidence }
    F2B8: Integer;
    F2BC: Integer;
    F2C0: Integer;
    F2C4: TAffineVector;                 { 2C4, 2D0, 2E0: three-dword stores / lea }
    F2D0: TAffineVector;
    F2DC: Byte;                          { 2DC byte stores 0..3 and compares }
    F2E0: TAffineVector;
    F2EC: TPersistentObjectList;         { 2EC created on demand, released here }
  public
    destructor Destroy; override;
  end;

implementation

{ @routine $0073C2E8 TXEditManager_Destroy }
destructor TXEditManager.Destroy;
begin
  F164.Destroy;
  F2EC.dep_0089E1B4;
  inherited;
end;
{ @end $0073C2E8 }

end.
