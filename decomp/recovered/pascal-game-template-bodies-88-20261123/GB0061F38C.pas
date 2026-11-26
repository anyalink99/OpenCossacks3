unit GB0061F38C;
//sym TC00612648.slot2
//keep ["TC00612648"]
interface
type
TC00612648 = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC, F10, F14, F18, F1C, F20, F24: Integer;
  F28: Byte;
  F2C, F30, F34, F38, F3C, F40, F44, F48: Integer;
  F4C: Byte;
  F50: Integer;
  procedure dep_004C43E0(Source: TObject);
  procedure slot2(Source: TObject);
end;
implementation
procedure TC00612648.dep_004C43E0(Source: TObject); begin end;
procedure TC00612648.slot2(Source: TObject);
begin
  if Source is TC00612648 then
    with TC00612648(Pointer(TC00612648)) do begin
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F24 := F24;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F3C := F3C;
      Self.F40 := F40;
      Self.F44 := F44;
      Self.F48 := F48;
      Self.F10 := F10;
      Self.FC := FC;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F4C := F4C;
      Self.F50 := F50;
    end;
  dep_004C43E0(Source);
end;
end.
