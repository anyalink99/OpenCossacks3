unit GB0058B370;
interface
type
TC0058AE98 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F19, F1A: Byte;
  Pad1: Byte;
  F1C, F20, F24, F28, F2C: Integer;
  F30: AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F19, F1A: Byte;
  Pad1: Byte;
  F1C, F20, F24, F28, F2C: Integer;
  F30: AnsiString;
  procedure dep_00425C8C(Src: TObject);
  procedure M(Src: TObject);
end;
implementation
procedure TX.dep_00425C8C(Src: TObject); begin end;
procedure TX.M(Src: TObject);
begin
  if Src is TC0058AE98 then
    with TC0058AE98(Src) do begin
      Self.F18 := F18;
      Self.F19 := F19;
      Self.F1A := F1A;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F30 := F30;
    end;
  dep_00425C8C(Src);
end;
end.
