unit GB00532B6C;
interface
type
TR30 = record A, B: Integer; end;
TL = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  Pad1: array[0..$30-$1C-1] of Byte;
  F30: TR30;
  function dep_0051F47C: Boolean;
  function dep_0051F21C: Boolean;
  function dep_0051F254: Boolean;
  function dep_0051F238: Boolean;
  function dep_0051F4A8: Boolean;
end;
TQ = class(TObject)
  function dep_00529B7C(A, B: Integer; P: TL): Boolean;
  function dep_0052C178(A, B: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TQ;
  F24: Integer;
  F28: Integer;
  function dep_0052F5A8: Boolean;
  function dep_00530E14(const V: Variant; A: Integer): Integer;
  function dep_00530E4C: Integer;
  function dep_0053365C(P: TL; A, B: Integer): Boolean;
  function dep_00530F90(A: Integer): Boolean;
  function dep_00530E8C(P: TL): Boolean;
  function dep_00530D0C(A, B: Integer): Boolean;
  function dep_0052F560: Integer;
  function sub_00532B6C(P1: TL): Boolean;
end;
function dep_0041BC14(const R: TR30): Boolean;
function dep_0041A80C(const R: TR30): Integer;
function dep_0051F578: Integer;
implementation
function TL.dep_0051F47C: Boolean; begin Result := False; end;
function TL.dep_0051F21C: Boolean; begin Result := False; end;
function TL.dep_0051F254: Boolean; begin Result := False; end;
function TL.dep_0051F238: Boolean; begin Result := False; end;
function TL.dep_0051F4A8: Boolean; begin Result := False; end;
function TQ.dep_00529B7C(A, B: Integer; P: TL): Boolean; begin Result := False; end;
function TQ.dep_0052C178(A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00530E14(const V: Variant; A: Integer): Integer; begin Result := 0; end;
function TX.dep_00530E4C: Integer; begin Result := 0; end;
function TX.dep_0053365C(P: TL; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00530F90(A: Integer): Boolean; begin Result := False; end;
function TX.dep_00530E8C(P: TL): Boolean; begin Result := False; end;
function TX.dep_00530D0C(A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_0052F560: Integer; begin Result := 0; end;
function dep_0041BC14(const R: TR30): Boolean; begin Result := False; end;
function dep_0041A80C(const R: TR30): Integer; begin Result := 0; end;
function dep_0051F578: Integer; begin Result := 0; end;
function TX.sub_00532B6C(P1: TL): Boolean;
var L4: Integer;
begin
  Result := False;
  if not dep_0052F5A8 then Exit;
  if P1.dep_0051F47C then
  begin
    if P1.dep_0051F21C then
    begin
      F28 := dep_00530E14(not dep_0041BC14(P1.F30), P1.F18);
      Result := F28 <> 0;
      Exit;
    end;
    L4 := dep_00530E4C;
    if P1.dep_0051F254 then
    begin
      if not dep_0053365C(P1, dep_00530E14(False, dep_0051F578), L4) then Exit;
    end
    else
    begin
      if not (P1.dep_0051F238 and dep_00530F90(L4) and dep_00530E8C(P1)) then Exit;
      F28 := L4;
    end;
  end
  else
  begin
    if not P1.dep_0051F4A8 then Exit;
    if P1.dep_0051F21C then
    begin
      F28 := dep_00530E14(not dep_0041A80C(P1.F30), P1.F18);
      Result := F28 <> 0;
      Exit;
    end;
    if not (dep_00530D0C(P1.F18, 0) and F20.dep_00529B7C(dep_0052F560, F28, P1) and F20.dep_0052C178(dep_0052F560, F28)) then Exit;
  end;
  Result := True;
end;
end.
