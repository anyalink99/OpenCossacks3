unit GB004CC354;
interface
type
TW004CC354_0 = class;
TV004CC354 = class;
TW004CC354_2 = class;
TW004CC354_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TV004CC354 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW004CC354_2;
  procedure sub_004CC354(A: TW004CC354_0);
end;
TW004CC354_2 = class(TObject)
  procedure dep_00890C10(P0: Single; P1: Single; P2: Single);
end;
function dep_004A38BC(var P0): Boolean;
implementation
procedure TW004CC354_2.dep_00890C10(P0: Single; P1: Single; P2: Single);
begin end;
function dep_004A38BC(var P0): Boolean;
begin Result := False; end;
procedure TV004CC354.sub_004CC354(A: TW004CC354_0);
begin
  if dep_004A38BC(A.F1C) then Exit;
  F48.dep_00890C10(A.F1C, A.F20, A.F24);
end;
end.
