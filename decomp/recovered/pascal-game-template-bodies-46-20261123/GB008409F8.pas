unit GB008409F8;
interface
type
TW008409F8_0 = class;
TV008409F8 = class;
TW008409F8_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
  function dep_00846A44: AnsiString;
end;
TV008409F8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
  procedure dep_008394B8(P0: TObject);
  procedure sub_008409F8(A: TW008409F8_0; B: Integer);
end;
implementation
procedure TW008409F8_0.V0;
begin end;
procedure TW008409F8_0.V1;
begin end;
procedure TW008409F8_0.V2;
begin end;
procedure TW008409F8_0.V3(var P0; P1: Integer);
begin end;
function TW008409F8_0.dep_00846A44: AnsiString;
begin Result := ''; end;
procedure TV008409F8.dep_008394B8(P0: TObject);
begin end;
procedure TV008409F8.sub_008409F8(A: TW008409F8_0; B: Integer);
begin
  if A = nil then Exit;
  dep_008394B8(A);
  FC := A.dep_00846A44;
  F10 := A.dep_00846A44;
  A.V3(F14, 4);
  A.V3(F18, 4);
end;
end.
