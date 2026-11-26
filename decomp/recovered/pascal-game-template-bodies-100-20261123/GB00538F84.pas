unit GB00538F84;
interface
type
TF28 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
end;
TF3C = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TF28;
  procedure dep_00517C98;
end;
TF38 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Pointer;
  function dep_00534C80: Boolean;
  function dep_00534510(P: Pointer): Boolean;
  function dep_0053464C(A, B: Pointer): Boolean;
  function dep_00534CB4: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TF38;
  F3C: TF3C;
  procedure V0(const S: AnsiString; A: Pointer; B: Integer); virtual; abstract;
  function dep_00539318(var P: Pointer): Boolean;
  function sub_00538F84(var P: Pointer): Boolean;
end;
function dep_0051F254(P: Pointer): Boolean;
function dep_0051F238(P: Pointer): Boolean;
implementation
procedure TF3C.dep_00517C98; begin end;
function TF38.dep_00534C80: Boolean; begin Result := False; end;
function TF38.dep_00534510(P: Pointer): Boolean; begin Result := False; end;
function TF38.dep_0053464C(A, B: Pointer): Boolean; begin Result := False; end;
function TF38.dep_00534CB4: Boolean; begin Result := False; end;
function TX.dep_00539318(var P: Pointer): Boolean; begin Result := False; end;
function dep_0051F254(P: Pointer): Boolean; begin Result := False; end;
function dep_0051F238(P: Pointer): Boolean; begin Result := False; end;
function TX.sub_00538F84(var P: Pointer): Boolean;
var L: Pointer; K: Byte;
begin
  Result := dep_00539318(L);
  K := F3C.F28.F14;
  while Result and (K in [7]) do begin
    F3C.dep_00517C98;
    Result := False;
    if not dep_0051F254(L) then begin
      V0('Syntax error: Line: %d, Column: %d: Variable expected', nil, 0);
      Break;
    end;
    if not F38.dep_00534C80 then Break;
    if not dep_00539318(P) then Break;
    if dep_0051F238(P) then begin
      if not F38.dep_00534510(P) then Exit;
      P := F38.F28;
    end;
    if not F38.dep_0053464C(L, P) then Break;
    if not F38.dep_00534CB4 then Break;
    L := F38.F28;
    K := F3C.F28.F14;
    Result := True;
  end;
  P := L;
end;
end.
