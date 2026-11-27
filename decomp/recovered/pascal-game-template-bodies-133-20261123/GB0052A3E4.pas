unit GB0052A3E4;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte;
  procedure dep_0051B584(B: Byte); end;
TSub = packed object(TBase) Pad4: array[4..$13] of Byte; P14: Pointer; B18: Byte; Pad19: array[$19..$1A] of Byte; end;
TPH = object F: Pointer;
  procedure dep_0051B4DC(P: Pointer); end;
TCmd = object(TBase)
  Pad4: array[4..$C] of Byte; P0D: TPH; Pad11: array[$11..$13] of Byte; P14: Pointer; B18: Byte;
  Sub19: TSub; I34: Integer; B38: Byte;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function dep_0052988C(P1, P2: Pointer; var R: TCmd; A, B: Integer): Boolean;
  function dep_00529754(P1, P2: Pointer; var S: TSub; C: Integer; D: Byte): Boolean;
  function dep_00529294(P: Pointer; var S: TSub; B: Byte): Boolean;
  function sub_0052A3E4(P1, P2, A1: Pointer): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
function dep_0051F21C(P: Pointer): Boolean;
function dep_0051F254(P: Pointer): Boolean;
function dep_0051F28C(P: Pointer): Boolean;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TPH.dep_0051B4DC(P: Pointer); begin end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.dep_0052988C(P1, P2: Pointer; var R: TCmd; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00529754(P1, P2: Pointer; var S: TSub; C: Integer; D: Byte): Boolean; begin Result := False; end;
function TX.dep_00529294(P: Pointer; var S: TSub; B: Byte): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function dep_0051F21C(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F254(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F28C(P: Pointer): Boolean; begin Result := False; end;
function TX.sub_0052A3E4(P1, P2, A1: Pointer): Boolean;
label E;
var R: TCmd; RA: Integer absolute R;
begin
  Self := Self; Self := Self; Self := Self; P1 := P1; A1 := A1; A1 := A1;
  Result := False;
  if (P1 <> nil) and (P2 <> nil) and (A1 <> nil) then begin
    dep_005290BC(R);
    if dep_0052988C(P1, P2, R, 0, -1) then begin
      if dep_0051F21C(A1) then begin
        if not dep_00529294(A1, R.Sub19, R.B1) then goto E;
      end else if dep_0051F254(A1) then begin
        if not dep_00529754(P1, A1, R.Sub19, 1, R.B1) then goto E;
      end else if dep_0051F28C(A1) then begin
        R.Sub19.dep_0051B584(3);
        R.Sub19.B1 := 3;
        R.Sub19.P14 := A1;
        R.Sub19.B18 := 5;
      end;
      R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'i.add', R);
      if dep_00529208(R) then Result := True;
    end;
  end;
E:
end;
end.
