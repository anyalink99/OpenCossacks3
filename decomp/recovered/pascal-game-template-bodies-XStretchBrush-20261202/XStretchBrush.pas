unit XStretchBrush;
{ Source revision of GB00792260 (game-template-bodies-96-20261123): the real unit XStretchBrush and its first class
  TXStretchGroupInfo (VMT 0x791220, size 0x70, parent TObject, InitTable: one dynamic array at 0x6C; IDR names its
  constructor XStretchBrush.TXStretchGroupInfo.Create, 0x792184). The field layout joins the accepted views and the
  native constructor: the constructor clears the integers at 4..0x10, 0x30..0x38, 0x54 and 0x68 and the bytes at
  0x2C, 0x2D and 0x64, and copies one 12-byte vector into 0x14, 0x20, 0x3C, 0x48 and 0x58; round 136's 0x792294 copies
  every field from another instance. Delphi 7 numbers the unit's anonymous types in declaration order and every class
  takes one number before its fields, so TXStretchGroupInfo is `.1` and its field at 0x6C is `.2` (array of Boolean,
  0x791184) inside `.3` (0x7911AC). }

interface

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
    destructor Destroy; override;
  end;

implementation

destructor TXStretchGroupInfo.Destroy;
begin
  F6C := nil;
  inherited Destroy;
end;

end.
