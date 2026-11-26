unit GB00530EDC;
//sym TX.sub_00530EDC
interface
type
TL = class(TObject)
  function dep_0051FC50(P: Pointer): TObject;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
end;
TX = class(TObject)
  procedure V0(const S: AnsiString; A, B: Integer); virtual;
  function dep_005304F8(L: TObject; Q: TQ): Boolean;
  function dep_005308F0(A: Pointer): Boolean;
  function dep_0053066C: Boolean;
  function sub_00530EDC(P: Pointer; Q: TQ; A: Pointer): Boolean;
end;
implementation
function TL.dep_0051FC50(P: Pointer): TObject; begin Result := nil; end;
procedure TX.V0(const S: AnsiString; A, B: Integer); begin end;
function TX.dep_005304F8(L: TObject; Q: TQ): Boolean; begin Result := False; end;
function TX.dep_005308F0(A: Pointer): Boolean; begin Result := False; end;
function TX.dep_0053066C: Boolean; begin Result := False; end;
function TX.sub_00530EDC(P: Pointer; Q: TQ; A: Pointer): Boolean;
var L: TObject;
begin
  Result := False;
  L := Q.F18.dep_0051FC50(P);
  if L = nil then
    V0('Syntax error: Line: %d, Column: %d: Invalid operator', 0, 0)
  else if dep_005304F8(L, Q) and ((A = nil) or dep_005308F0(A)) and dep_0053066C then
    Result := True;
end;
end.
