unit GB0061546CW0;
interface
type
TW0061546C_0 = class;
TV0061546C = class;
TW0061546C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  FD: Byte;
  Pad1: array[0..1] of Byte;
  F10: Integer;
  Pad2: array[0..19] of Byte;
  F28: Byte;
  F29: Byte;
  Pad3: array[0..1] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  function dep_00615218: AnsiString;
end;
TV0061546C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  FD: Byte;
  Pad1: array[0..1] of Byte;
  F10: Integer;
  Pad2: array[0..19] of Byte;
  F28: Byte;
  F29: Byte;
  Pad3: array[0..1] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  procedure dep_006152D8(const P0: AnsiString);
  procedure dep_004C43E0(P0: TObject);
  procedure sub_0061546C(A: TW0061546C_0; B: Integer);
end;
TC00611EB8 = class(TW0061546C_0) end;
implementation
function TW0061546C_0.dep_00615218: AnsiString;
begin Result := ''; end;
procedure TV0061546C.dep_006152D8(const P0: AnsiString);
begin end;
procedure TV0061546C.dep_004C43E0(P0: TObject);
begin end;
procedure TV0061546C.sub_0061546C(A: TW0061546C_0; B: Integer);
begin
  if (A is TC00611EB8) then begin
with TW0061546C_0(A) do begin
dep_006152D8(dep_00615218);
Self.F10 := F10;
Self.FD := FD;
Self.FC := FC;
Self.F28 := F28;
Self.F29 := F29;
Self.F2C := F2C;
Self.F30 := F30;
Self.F34 := F34;
end;
end;
  dep_004C43E0(A);
end;
end.
