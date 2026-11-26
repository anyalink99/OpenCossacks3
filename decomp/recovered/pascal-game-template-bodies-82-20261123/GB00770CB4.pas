unit GB00770CB4;
interface
type
TE = class(TObject)
  F4: Integer;
  F8: Pointer;
end;
TA = array[0..1000] of TE;
PA = ^TA;
TL = class(TObject)
  F4: Integer;
  F8: PA;
  FC: Integer;
end;
TX = class(TObject)
  Pad: array[0..$38C-5] of Byte;
  F38C: TL;
  function dep_0076BFE4(Q, P: Pointer): Boolean;
  function sub_00770CB4(P: Pointer): Boolean;
end;
implementation
function TX.dep_0076BFE4(Q, P: Pointer): Boolean; begin Result := False; end;
function TX.sub_00770CB4(P: Pointer): Boolean;
var I: Integer;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  Result := False;
  for I := 0 to F38C.FC - 1 do begin
    if F38C.F8^[I].F8 = P then Result := True
    else Result := dep_0076BFE4(F38C.F8^[I].F8, P);
    if Result then Exit;
  end;
end;
end.
