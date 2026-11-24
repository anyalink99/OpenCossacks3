unit GB004FB178I0;
interface
type
TV004FB178 = class;
TV004FB178 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004FB2F0(P0: Integer): Integer;
  procedure sub_004FB178(A: Integer);
end;
procedure dep_004F93E4(P0: Integer; P1: Integer);
implementation
function TV004FB178.dep_004FB2F0(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_004F93E4(P0: Integer; P1: Integer);
begin end;
procedure TV004FB178.sub_004FB178(A: Integer);
var I1: Integer;
begin
  for I1 := 0 to ((FC) - 1) do begin
dep_004F93E4(dep_004FB2F0(I1), A);
end;
end;
end.
