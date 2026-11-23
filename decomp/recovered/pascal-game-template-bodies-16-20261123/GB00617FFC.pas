unit GB00617FFC;
interface
type
TV00617FFC = class;
TV00617FFC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  function dep_0061804C: Integer;
  procedure sub_00617FFC(A: Integer);
end;
function dep_00863C3C(P0: Integer; P1: Integer): Integer;
implementation
function TV00617FFC.dep_0061804C: Integer;
begin Result := 0; end;
function dep_00863C3C(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV00617FFC.sub_00617FFC(A: Integer);
begin
  if dep_0061804C = 0 then Exit;
  F10 := dep_00863C3C(dep_0061804C, A);
end;
end.
