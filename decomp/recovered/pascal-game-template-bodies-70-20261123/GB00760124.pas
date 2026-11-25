unit GB00760124;
interface
type
TK = (k0, k1, k2, k3, k4, k5, k6, k7, k8, k9);
TWW = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
end;
TW10 = class(TObject)
  procedure dep_00886498(A: TWW);
  procedure dep_0050CF2C(A: TWW);
  procedure dep_0088388C(A: TWW);
  procedure dep_0087E5D8(A: TWW);
  procedure dep_00879E78(A: TWW);
  procedure dep_00803414(A: TWW);
  procedure dep_007FFEC8(A: TWW);
  procedure dep_007F90AC(A: TWW);
  procedure dep_007F01BC(A: TWW);
end;
TV00760124 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TW10;
  function dep_0075F3C0: TK;
  function sub_00760124(A: TWW): Boolean;
end;
var
  dep_008FA52C: array[TK] of AnsiString;
implementation
procedure TWW.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TW10.dep_00886498(A: TWW); begin end;
procedure TW10.dep_0050CF2C(A: TWW); begin end;
procedure TW10.dep_0088388C(A: TWW); begin end;
procedure TW10.dep_0087E5D8(A: TWW); begin end;
procedure TW10.dep_00879E78(A: TWW); begin end;
procedure TW10.dep_00803414(A: TWW); begin end;
procedure TW10.dep_007FFEC8(A: TWW); begin end;
procedure TW10.dep_007F90AC(A: TWW); begin end;
procedure TW10.dep_007F01BC(A: TWW); begin end;
function TV00760124.dep_0075F3C0: TK; begin Result := k0; end;
function TV00760124.sub_00760124(A: TWW): Boolean;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('Name', FC);
    A.dep_008971C4('PFXType', dep_008FA52C[dep_0075F3C0]);
    if dep_0075F3C0 = k2 then F10.dep_00886498(A)
    else if dep_0075F3C0 = k1 then F10.dep_0050CF2C(A)
    else if dep_0075F3C0 = k3 then F10.dep_0088388C(A)
    else if dep_0075F3C0 = k4 then F10.dep_0087E5D8(A)
    else if dep_0075F3C0 = k5 then F10.dep_00879E78(A)
    else if dep_0075F3C0 = k6 then F10.dep_00803414(A)
    else if dep_0075F3C0 = k7 then F10.dep_007FFEC8(A)
    else if dep_0075F3C0 = k8 then F10.dep_007F90AC(A)
    else if dep_0075F3C0 = k9 then F10.dep_007F01BC(A);
  end;
end;
end.
