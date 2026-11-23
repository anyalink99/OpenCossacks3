unit GB0057DA30;
interface
type
TW0057DA30_0 = class;
TV0057DA30 = class;
TW0057DA30_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
  function dep_00846A44: AnsiString;
end;
TV0057DA30 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure dep_0057DC54(const P0: AnsiString);
  procedure sub_0057DA30(A: TW0057DA30_0; B: Integer);
end;
implementation
procedure TW0057DA30_0.V0;
begin end;
procedure TW0057DA30_0.V1;
begin end;
procedure TW0057DA30_0.V2;
begin end;
procedure TW0057DA30_0.V3(var P0; P1: Integer);
begin end;
function TW0057DA30_0.dep_00846A44: AnsiString;
begin Result := ''; end;
procedure TV0057DA30.dep_0057DC54(const P0: AnsiString);
begin end;
procedure TV0057DA30.sub_0057DA30(A: TW0057DA30_0; B: Integer);
var L4: AnsiString;
begin
  if Pointer(A) = nil then Exit;
  L4 := A.dep_00846A44;
  dep_0057DC54(L4);
  F20 := 0;
  A.V3(F24, 16);
  A.V3(FC, 4);
  A.V3(F10, 4);
  A.V3(F18, 4);
  A.V3(F14, 4);
  A.V3(F1C, 4);
end;
end.
