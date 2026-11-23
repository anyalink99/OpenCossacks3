unit GB00834C64;
interface
type
TW00834C64_0 = class;
TV00834C64 = class;
TW00834C64_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
  function dep_00846A44: AnsiString;
end;
TV00834C64 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  procedure sub_00834C64(A: TW00834C64_0; B: Integer);
end;
implementation
procedure TW00834C64_0.V0;
begin end;
procedure TW00834C64_0.V1;
begin end;
procedure TW00834C64_0.V2;
begin end;
procedure TW00834C64_0.V3(var P0; P1: Integer);
begin end;
function TW00834C64_0.dep_00846A44: AnsiString;
begin Result := ''; end;
procedure TV00834C64.sub_00834C64(A: TW00834C64_0; B: Integer);
begin
  if A = nil then Exit;
  F10 := A.dep_00846A44;
  A.V3(F14, 4);
  A.V3(F18, 4);
  A.V3(F1C, 4);
end;
end.
