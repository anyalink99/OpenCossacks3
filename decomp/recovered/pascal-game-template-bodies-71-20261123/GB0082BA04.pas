//sym TV0082BA04.Create
//extra u/gc82ba04.pas
unit GB0082BA04;
{$G+}
interface
uses GC0082BA04;
type
TV0082BA04 = class(TObject)
  F4: TObject;
  F8: Boolean;
  FC, F10, F14, F18, F1C, F20, F24, F28, F2C, F30, F34: Single;
  F38: Integer;
  F3C: Boolean;
  F40: Integer;
  F44: Single;
  F48, F54, F60, F6C, F78: TVec3;
  F84, F88: Single;
  F8C, F8D: Boolean;
  F90, F94, F98, F9C, FA0: Single;
  FA4, FA5: Boolean;
  FA8, FAC: Single;
  constructor Create(P: TObject);
end;
implementation
constructor TV0082BA04.Create(P: TObject);
begin
  F4 := P;
  F8 := True;
  FC := 1; F10 := 0.08; F14 := 1.5; F18 := 0.01; F1C := 5; F20 := 0.5; F24 := 4;
  F28 := 0.01; F2C := 0.02; F30 := 0.003; F34 := 45;
  F38 := 4;
  F3C := True;
  F40 := 4;
  F44 := 0;
  F48 := dep_008F4A98; F54 := dep_008F4A98; F60 := dep_008F4A98; F6C := dep_008F4A98; F78 := dep_008F4A98;
  F84 := 0; F88 := 0;
  F8C := False; F8D := False;
  F90 := 0; F94 := 0; F98 := 0; F9C := 0; FA0 := 0;
  FA4 := False; FA5 := False;
  FA8 := 0; FAC := 0;
end;
end.
