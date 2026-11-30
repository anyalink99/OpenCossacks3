unit GB00518184_R2s;
interface
type
TX = class(TObject)
  Pad4: array[0..$34-5] of Byte;
  F34, F38, F3C: Integer;
  function M: string;
end;
function dep_005181A0(A, B, C: Integer; S: string): string;
implementation
function dep_005181A0(A, B, C: Integer; S: string): string; begin Result := S; end;
function TX.M: string;
begin
  Result := dep_005181A0(F34, F38, F3C, '');
end;
end.
