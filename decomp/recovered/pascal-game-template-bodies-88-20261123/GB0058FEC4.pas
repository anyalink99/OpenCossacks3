unit GB0058FEC4;
//sym TC0058F508.slot2
//keep ["TC0058F508"]
interface
type
TC0058F508 = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC, F10: AnsiString;
  F14, F18, F1C: Integer;
  F20: Single;
  F24, F26: Word;
  F28, F2C, F30: Integer;
  F34: Byte;
  F38, F3C, F40: Integer;
  procedure dep_00425698(Source: TObject);
  procedure slot2(Source: TObject);
end;
implementation
procedure TC0058F508.dep_00425698(Source: TObject); begin end;
procedure TC0058F508.slot2(Source: TObject);
begin
  dep_00425698(Source);
  if Source is TC0058F508 then
    with TC0058F508(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20 := F26;
      Self.F24 := F24;
      Self.F26 := F26;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F3C := F3C;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F40 := F40;
    end;
end;
end.
