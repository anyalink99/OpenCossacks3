unit GB006D17F0;
interface
type
TQ = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TObject;
end;
TC0081EDE0 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TQ;
end;
TB = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
end;
TC007C3160 = class(TObject)
  function dep_007CFD08: TB;
end;
TX = class(TObject)
  function dep_004CC5C8: TObject;
  function sub_006D17F0: TObject;
end;
implementation
function TC007C3160.dep_007CFD08: TB; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
function TX.sub_006D17F0: TObject;
var O: TObject; A: TC007C3160; B: TB; C: TC0081EDE0;
begin
  Result := nil;
  O := dep_004CC5C8;
  if O <> nil then begin
    if O is TC007C3160 then A := TC007C3160(O) else A := nil;
    if A <> nil then B := A.dep_007CFD08 else B := nil;
    if (B <> nil) and (B.F58 is TC0081EDE0) then C := TC0081EDE0(B.F58) else C := nil;
    if C <> nil then Result := C.F58.F190;
  end;
end;
end.
