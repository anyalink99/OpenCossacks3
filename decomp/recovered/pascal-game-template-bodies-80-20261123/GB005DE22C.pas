unit GB005DE22C;
interface
type
TIt = class(TObject)
  function dep_005DDBE8(B: Integer): AnsiString;
end;
T4 = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TIt;
end;
TX = class(TObject)
  F4: T4;
  function dep_005DE0D0(A: Integer): Integer;
  function dep_005DE2D8(const S: AnsiString): AnsiString;
  function sub_005DE22C(A, B: Integer; Flag: Boolean): AnsiString;
end;
implementation
function TIt.dep_005DDBE8(B: Integer): AnsiString; begin end;
function T4.dep_0089DF30(I: Integer): TIt; begin Result := nil; end;
function TX.dep_005DE0D0(A: Integer): Integer; begin Result := 0; end;
function TX.dep_005DE2D8(const S: AnsiString): AnsiString; begin end;
function TX.sub_005DE22C(A, B: Integer; Flag: Boolean): AnsiString;
var I: Integer;
begin
  I := dep_005DE0D0(A);
  if (I >= 0) and (I < F4.FC) then
  begin
    if Flag then
      Result := dep_005DE2D8(F4.dep_0089DF30(I).dep_005DDBE8(B))
    else
      Result := F4.dep_0089DF30(I).dep_005DDBE8(B);
  end
  else
    Result := '';
end;
end.
