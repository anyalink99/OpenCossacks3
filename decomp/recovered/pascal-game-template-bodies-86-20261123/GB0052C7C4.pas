unit GB0052C7C4;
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
  function sub_0052C7C4(P1, P2: Pointer): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function TX.sub_0052C7C4(P1, P2: Pointer): Boolean;
var R: TCmd;
begin
  Result := False;
  if P2 <> nil then begin
    dep_005290BC(R);
    R.dep_0051B584(3);
    R.B1 := 3;
    R.P14 := P2;
    R.B18 := 2;
    R.B38 := 6;
    R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'jmp', R);
    if dep_00529208(R) then Result := True;
  end;
end;
end.
