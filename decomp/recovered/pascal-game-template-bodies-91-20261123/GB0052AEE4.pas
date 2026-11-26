unit GB0052AEE4;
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
TW = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Pointer;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function sub_0052AEE4(W: TW; B: Boolean): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
procedure dep_0051D0C4;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TPH.dep_0051B4DC(P: Pointer); begin end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
procedure dep_0051D0C4; begin end;
function TX.sub_0052AEE4(W: TW; B: Boolean): Boolean;
label E;
var R: TCmd;
begin
  Self := Self; Self := Self;
  Result := False;
  if B then begin
    dep_005290BC(R);
    R.dep_0051B584(1);
    R.B1 := 3;
    R.B2 := 1;
    R.B3 := 5;
    R.Sub19.dep_0051B584(0);
    R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'push', R);
    if not dep_00529208(R) then goto E;
    R.dep_0051B584(3);
    R.B1 := 3;
    R.P0D.dep_0051B4DC(W.F68);
    R.Sub19.dep_0051B584(0);
    R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'push', R);
    if not dep_00529208(R) then goto E;
    R.dep_0051B584(3);
    R.B1 := 3;
    R.P0D.dep_0051B4DC(@dep_0051D0C4);
    R.B18 := 1;
    R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'call', R);
    if not dep_00529208(R) then goto E;
  end;
  Result := True;
E:
end;
end.
