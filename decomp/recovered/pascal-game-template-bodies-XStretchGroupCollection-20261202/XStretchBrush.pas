unit XStretchBrush;
{$A4}
{ Source revision of GB0079AFBC (game-template-bodies-140-20261123) and GB0079AE44a (game-template-bodies-142-20261123):
  the real unit XStretchBrush with its first three classes in their native order:
    TXStretchGroupInfo        VMT 0x791220, size 0x70 (the layout of the XStretchBrush revision of 2026-12-02, ANONU;
                              its methods stay in that layer)
    TXStretchGroupInfoList    VMT 0x791294, size 0x1C: a persistent object list that adds no fields
    TXStretchGroupCollection  VMT 0x7913A8, size 0x44, InitTable: the dynamic array at 0x0C
  TXStretchGroupCollection's layout follows its native constructor 0x79AD10 (the list at 4 created through
  TXStretchGroupInfoList.Create 0x79ABF4, the Boolean at 8, the count parameter at 0x10, the Booleans at 0x15 and
  0x30, three 12-byte vectors at 0x18, 0x24 and 0x34 copied from one vector) and the two routines below; its dword at
  0x40 is read or written by none of the class's routines (0x79AD10, 0x79ADA8, 0x79ADDC, 0x79AE00, 0x79AE44,
  0x79AEA8, 0x79AEBC, 0x79AFBC): a layout-only field (owner decision V5, 2026-12-02).
  Delphi 7 numbers the unit's anonymous types in declaration order and every class declaration takes one number
  before its fields: TXStretchGroupInfo `.1`, its F6C `.2`/`.3`, TXStretchGroupInfoList `.4`,
  TXStretchGroupCollection `.5` and its F0C `.6` (0x791334, array of Integer), the native record. }

interface

uses
  OSWPersistentClasses;

type
  TXStretchGroupVector = array[0..2] of Single;

  TXStretchGroupInfo = class(TObject)
    F4, F8, FC, F10: Integer;                 { 04 }
    F14: TXStretchGroupVector;                { 14 }
    F20: TXStretchGroupVector;                { 20 }
    F2C: Boolean;                             { 2C }
    F2D: Boolean;                             { 2D }
    F30, F34, F38: Integer;                   { 30 }
    F3C: TXStretchGroupVector;                { 3C }
    F48: TXStretchGroupVector;                { 48 }
    F54: Integer;                             { 54 }
    F58: TXStretchGroupVector;                { 58 }
    F64: Boolean;                             { 64 }
    F68: Integer;                             { 68 }
    F6C: array of array of Boolean;           { 6C }
  end;

  TXStretchGroupInfoList = class(TPersistentObjectList);

  TXStretchGroupCollection = class(TObject)
    F4: TXStretchGroupInfoList;               { 04 }
    F8: Boolean;                              { 08 }
    F0C: array of Integer;                    { 0C }
    F10: Integer;                             { 10 }
    F14: Boolean;                             { 14 }
    F15: Boolean;                             { 15 }
    F18: TXStretchGroupVector;                { 18 }
    F24: TXStretchGroupVector;                { 24 }
    F30: Boolean;                             { 30 }
    F34: TXStretchGroupVector;                { 34 }
    F40: Integer;                             { 40 layout-only (V5) }
    procedure sub_0079AE44(Source: TXStretchGroupCollection);
    procedure sub_0079AFBC(Count: Integer);
  end;

implementation

procedure TXStretchGroupCollection.sub_0079AE44(Source: TXStretchGroupCollection);
begin
  F0C := Source.F0C;
  F14 := Source.F14;
  F15 := Source.F15;
  F18 := Source.F18;
  F24 := Source.F24;
  F30 := Source.F30;
  F34 := Source.F34;
end;

procedure TXStretchGroupCollection.sub_0079AFBC(Count: Integer);
begin
  if Count > 32 then
    Count := 32
  else if Count < 1 then
    Count := 1;
  SetLength(F0C, Count);
end;

end.
