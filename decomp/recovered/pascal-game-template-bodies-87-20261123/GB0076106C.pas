unit GB0076106C;
interface
type
TB4 = class;
TB = class(TObject)
  F4: TB4;
  Pad0: array[0..$28-9] of Byte;
  F28: Integer;
end;
TB4 = class(TObject)
  F4: TB;
end;
TC007C3160 = class(TB)
  function dep_007C330C: Boolean;
  procedure dep_007CA360(A: Integer);
end;
TA = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TB;
end;
TX = class(TObject)
  procedure M(A: TA);
end;
implementation
function TC007C3160.dep_007C330C: Boolean; begin Result := False; end;
procedure TC007C3160.dep_007CA360(A: Integer); begin end;
procedure TX.M(A: TA);
var B: TB;
begin
  B := A.F98;
  if B.F28 <> 0 then begin
    B := B.F4.F4;
    if (B is TC007C3160) and TC007C3160(B).dep_007C330C then
      TC007C3160(B).dep_007CA360(A.F98.F28);
  end;
end;
end.
