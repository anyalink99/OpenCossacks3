unit GB00529B7C;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte;
  procedure dep_0051B584(B: Byte); end;
TPH = object F: Pointer;
  procedure dep_0051B4DC(P: Pointer); end;
TA = object(TBase) Pad4: array[4..$18] of Byte; end;
TSub = object(TBase) Pad4: array[4..$C] of Byte; PD: TPH; Pad11: array[$11..$1A] of Byte; end;
TCmd = packed record A: TA; B: TSub; Code: Integer; B38: Byte; end;
TT = class(TObject)
  function dep_0051F38C: Boolean;
  function dep_0051F34C: Boolean;
end;
TV = class(TObject)
  Pad0: array[4..$17] of Byte;
  F18: TT;
  function dep_0051F254: Boolean;
  function dep_0051F270: Boolean;
  function dep_0051F44C: Boolean;
  function dep_0051F47C: Boolean;
  function dep_0051F500: Boolean;
  function dep_0051F21C: Boolean;
  function dep_0052085C: Integer;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function dep_00529754(P: Pointer; A: TV; var O; N1: Integer; N2: Byte): Boolean;
  function dep_0052988C(P: Pointer; A: TV; var O; N1, N2: Integer): Boolean;
  function dep_005292CC(P: Pointer; A: TV; N1, N2: Integer): Boolean;
  function dep_00529294(A: TV; var O; N: Byte): Boolean;
  function sub_00529B7C(P1: Pointer; P2, P3: TV): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
implementation
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TPH.dep_0051B4DC(P: Pointer); begin end;
function TT.dep_0051F38C: Boolean; begin Result := False; end;
function TT.dep_0051F34C: Boolean; begin Result := False; end;
function TV.dep_0051F254: Boolean; begin Result := False; end;
function TV.dep_0051F270: Boolean; begin Result := False; end;
function TV.dep_0051F44C: Boolean; begin Result := False; end;
function TV.dep_0051F47C: Boolean; begin Result := False; end;
function TV.dep_0051F500: Boolean; begin Result := False; end;
function TV.dep_0051F21C: Boolean; begin Result := False; end;
function TV.dep_0052085C: Integer; begin Result := 0; end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.dep_00529754(P: Pointer; A: TV; var O; N1: Integer; N2: Byte): Boolean; begin Result := False; end;
function TX.dep_0052988C(P: Pointer; A: TV; var O; N1, N2: Integer): Boolean; begin Result := False; end;
function TX.dep_005292CC(P: Pointer; A: TV; N1, N2: Integer): Boolean; begin Result := False; end;
function TX.dep_00529294(A: TV; var O; N: Byte): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function TX.sub_00529B7C(P1: Pointer; P2, P3: TV): Boolean;
var I: TCmd; IA: Integer absolute I;
begin
  Result := False;
  if not P2.dep_0051F254 then Exit;
  if not P3.dep_0051F270 then Exit;
  if not ((P2.dep_0051F44C and P3.dep_0051F44C) or (P2.dep_0051F47C and P3.dep_0051F47C) or P2.dep_0051F500) then Exit;
  dep_005290BC(I);
  if P2.F18.dep_0051F38C and not P3.F18.dep_0051F38C and P3.dep_0051F254 then begin
    if not dep_0052988C(P1, P3, I.B, 0, 0) then Exit;
    I.A.dep_0051B584(1);
    I.A.B1 := 3;
    I.A.B2 := 1;
    I.A.B3 := 1;
    I.Code := dep_0052260C(dep_00522100(I.B), 'lea', I);
    if not dep_00529208(I) then Exit;
    if not dep_0052988C(P1, P2, I.A, 0, 0) then Exit;
    I.B.dep_0051B584(1);
    I.B.B1 := 3;
    I.B.B2 := 1;
    I.B.B3 := 1;
    I.Code := dep_0052260C(dep_00522100(I.B), 'mov.u', I);
    if not dep_00529208(I) then Exit;
  end else if P2.F18.dep_0051F34C xor P3.F18.dep_0051F34C then begin
    if not P2.F18.dep_0051F34C then Exit;
    if P3.dep_0051F21C then begin
      if not dep_0052988C(P1, P2, I.A, 1, 0) then Exit;
      I.B.dep_0051B584(3);
      I.B.B1 := I.A.B1;
      I.B.PD.dep_0051B4DC(Pointer(P3.dep_0052085C));
      I.Code := dep_0052260C(dep_00522100(I.B), 'mov.u', I);
      if not dep_00529208(I) then Exit;
    end else begin
      if not dep_005292CC(P1, P3, 1, 0) then Exit;
      if not dep_0052988C(P1, P2, I.A, 0, 0) then Exit;
      I.Code := dep_0052260C(dep_00522100(I.B), 'f.store.f.pop', I);
      if not dep_00529208(I) then Exit;
    end;
  end else begin
    if not dep_0052988C(P1, P2, I.A, 0, 0) then Exit;
    if P3.dep_0051F21C then begin
      if not dep_00529294(P3, I.B, I.A.B1) then Exit;
    end else
      if not dep_00529754(P1, P3, I.B, 1, I.A.B1) then Exit;
    I.Code := dep_0052260C(dep_00522100(I.B), 'mov.u', I);
    if not dep_00529208(I) then Exit;
  end;
  Result := True;
end;
end.
