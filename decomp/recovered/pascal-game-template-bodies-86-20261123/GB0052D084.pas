unit GB0052D084;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte; procedure dep_0051B584(B: Byte); end;
TSub = object(TBase) Pad: array[4..$1A] of Byte; end;
TPH = object F: Pointer; procedure dep_0051B4DC(P: Pointer); end;
TCmd = object(TBase)
  Pad4: array[4..$C] of Byte; P0D: TPH; Pad11: array[$11..$13] of Byte; P14: Pointer; B18: Byte;
  Sub19: TSub; I34: Integer; B38: Byte;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function dep_0052C838(P1, P2, P3: Pointer): Boolean;
  function dep_0052CCF4(P1, P2, P3, P4: Pointer): Boolean;
  function sub_0052D084(P1, P2, A1, A2: Pointer): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
function dep_0051F21C(P: Pointer): Boolean;
function dep_0051F1E8(P: Pointer): Boolean;
function dep_0051F4D4(P: Pointer): Boolean;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TPH.dep_0051B4DC(P: Pointer); begin end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.dep_0052C838(P1, P2, P3: Pointer): Boolean; begin Result := False; end;
function TX.dep_0052CCF4(P1, P2, P3, P4: Pointer): Boolean; begin Result := False; end;
function dep_0051F21C(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F1E8(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F4D4(P: Pointer): Boolean; begin Result := False; end;
function TX.sub_0052D084(P1, P2, A1, A2: Pointer): Boolean;
label E, T;
var R: TCmd;
begin
  Self := Self; Self := Self; P2 := P2; P2 := P2; A1 := A1; A1 := A1;
  Result := False;
  if A2 <> nil then begin
    if dep_0051F21C(P2) and not dep_0051F21C(A1) then begin
      if not dep_0052CCF4(P1, A1, P2, A2) then goto E;
      goto T;
    end else if not dep_0052C838(P1, P2, A1) then goto E;
    dep_005290BC(R);
    R.dep_0051B584(3);
    R.B1 := 3;
    R.P14 := A2;
    R.B18 := 2;
    R.Sub19.dep_0051B584(0);
    R.B38 := 7;
    if (dep_0051F1E8(P2) or dep_0051F1E8(A1)) and not dep_0051F4D4(P2) and not dep_0051F4D4(A1) then
      R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'jge', R)
    else
      R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'jae', R);
    if dep_00529208(R) then begin
T:
      Result := True;
    end;
  end;
E:
end;
end.
