unit GB00517FD4;
interface
type
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  function sub_00517FD4: AnsiString;
end;
function dep_00517FF0(A, B, C, D: Integer): AnsiString;
implementation
function dep_00517FF0(A, B, C, D: Integer): AnsiString; begin Result := ''; end;
function TX.sub_00517FD4: AnsiString;
begin
  Result := dep_00517FF0(F34, F38, F3C, 0);
end;
end.
