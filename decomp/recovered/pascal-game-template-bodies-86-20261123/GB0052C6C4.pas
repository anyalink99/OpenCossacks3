unit GB0052C6C4;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte; procedure dep_0051B584(B: Byte); end;
TSub = object(TBase) Pad: array[4..$1A] of Byte; end;
TCmd = object(TBase)
  Pad4: array[4..$13] of Byte; P14: Pointer; B18: Byte;
  Sub19: TSub; I34: Integer; B38: Byte;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function dep_0052988C(P1, P2: Pointer; var R: TCmd; A, B: Integer): Boolean;
  function dep_00529754(P1, P2: Pointer; var S: TSub; C: Integer; D: Byte): Boolean;
  function sub_0052C6C4(P1, P2, A1: Pointer): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
function dep_0051F254(P: Pointer): Boolean;
function dep_0051F270(P: Pointer): Boolean;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.dep_0052988C(P1, P2: Pointer; var R: TCmd; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00529754(P1, P2: Pointer; var S: TSub; C: Integer; D: Byte): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function dep_0051F254(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F270(P: Pointer): Boolean; begin Result := False; end;
function TX.sub_0052C6C4(P1, P2, A1: Pointer): Boolean;
var L: packed record Res: Boolean; R: TCmd; end;
begin
  Self := Self; Self := Self; P1 := P1; P1 := P1; P2 := P2;
  L.Res := False;
  if dep_0051F254(P2) and dep_0051F270(A1) then begin
    dep_005290BC(L.R);
    if dep_0052988C(P1, P2, L.R, 0, 0) and dep_00529754(P1, A1, L.R.Sub19, 1, L.R.B1) then begin
      L.R.I34 := dep_0052260C(dep_00522100(L.R.Sub19), 'xor', L.R);
      if dep_00529208(L.R) then L.Res := True;
    end;
  end;
  Result := L.Res;
end;
end.
