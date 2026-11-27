unit GB00529754;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte;
  procedure dep_0051B584(B: Byte); end;
TSub = object(TBase) Pad: array[4..$1A] of Byte; end;

THead = object(TBase)
  Pad4: array[4..$13] of Byte; P14: Pointer; B18: Byte;
end;
TCmd = packed record
  Head: THead; Sub19: TSub; I34: Integer; B38: Byte;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function dep_0052988C(P1, P2: Pointer; var R; A, B: Byte): Boolean;
  function dep_00529294(P: Pointer; var S: TSub; B: Byte): Boolean;
  function sub_00529754(P1, P2: Pointer; var Out: THead; C, D: Byte): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
function dep_0051F21C(P: Pointer): Boolean;
function dep_0051F1E8(P: Pointer): Boolean;
function dep_0051F3C8(P: Pointer): Boolean;
function dep_0051F3F4(P: Pointer): Boolean;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.dep_0052988C(P1, P2: Pointer; var R; A, B: Byte): Boolean; begin Result := False; end;
function TX.dep_00529294(P: Pointer; var S: TSub; B: Byte): Boolean; begin Result := False; end;
function dep_0051F21C(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F1E8(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F3C8(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F3F4(P: Pointer): Boolean; begin Result := False; end;
function TX.sub_00529754(P1, P2: Pointer; var Out: THead; C, D: Byte): Boolean;
label E, X;
var R: TCmd;
  IA: Integer absolute R;
begin
  Result := False;
  dep_005290BC(R);
  if dep_0051F21C(P2) then begin
    if D = 0 then D := 3;
    if not dep_00529294(P2, R.Sub19, D) then goto E;
    goto X;
  end;
  if dep_0051F3C8(P2) then goto E;
  if dep_0051F3F4(P2) then goto E;
  if not dep_0052988C(P1, P2, R.Sub19, C, 0) then goto E;
  if D = 0 then D := R.Sub19.B1;
X:
  R.Head.dep_0051B584(1);
  R.Head.B2 := 1;
  R.Head.B3 := C;
  R.Head.B1 := D;
  if D < R.Sub19.B1 then R.Sub19.B1 := D;
  if dep_0051F1E8(P2) then
    R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'mov.s', R)
  else
    R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'mov.u', R);
  if dep_00529208(R) then begin
    Out := R.Head;
    Result := True;
  end;
E:
end;
end.
