unit GB0074DE7C;
interface
type
TV0074DE7C = class;
TW0074DE7C_1 = class;
TV0074DE7C = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW0074DE7C_1;
  function dep_0075380C: Integer;
  procedure sub_0074DE7C(A: Integer);
end;
TW0074DE7C_1 = class(TObject)
  procedure dep_00425024(P0: Integer; P1: Integer; P2: Integer);
  function dep_00576F90: Integer;
end;
procedure dep_00739268(P0: Integer; P1: Integer);
implementation
function TV0074DE7C.dep_0075380C: Integer;
begin Result := 0; end;
procedure TW0074DE7C_1.dep_00425024(P0: Integer; P1: Integer; P2: Integer);
begin end;
function TW0074DE7C_1.dep_00576F90: Integer;
begin Result := 0; end;
procedure dep_00739268(P0: Integer; P1: Integer);
begin end;
procedure TV0074DE7C.sub_0074DE7C(A: Integer);
begin
  F50.dep_00425024(A, 0, 0);
  if dep_0075380C = 0 then Exit;
  dep_00739268(dep_0075380C, F50.dep_00576F90);
end;
end.
