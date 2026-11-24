unit GB0086A228W0;
interface
type
TW0086A228_0 = class;
TV0086A228 = class;
TW0086A228_0 = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Byte;
  Pad1: array[0..2] of Byte;
  F174: AnsiString;
  Pad2: array[0..3] of Byte;
  F17C: AnsiString;
  Pad3: array[0..3] of Byte;
  F184: Integer;
end;
TV0086A228 = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Byte;
  Pad1: array[0..6] of Byte;
  F178: AnsiString;
  F17C: AnsiString;
  Pad2: array[0..3] of Byte;
  F184: Integer;
  procedure dep_008687D0(P0: TObject);
  procedure sub_0086A228(A: TW0086A228_0);
end;
TC0086724C = class(TW0086A228_0) end;
implementation
procedure TV0086A228.dep_008687D0(P0: TObject);
begin end;
procedure TV0086A228.sub_0086A228(A: TW0086A228_0);
begin
  if not (A is TC0086724C) then Exit;
  dep_008687D0(A);
with TW0086A228_0(A) do begin
  Self.F170 := F170;
  Self.F178 := F174;
  Self.F17C := F17C;
  Self.F184 := F184;
end;
end;
end.
