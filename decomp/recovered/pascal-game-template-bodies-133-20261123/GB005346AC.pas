unit GB005346AC;
interface
type
TT = class(TObject)
  function V0(O: TT): Boolean; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10(O: TT): Boolean; virtual;
end;
TN = class(TObject)
  Pad: array[0..$10-4-1] of Byte;
  F10: Byte;
  Pad2: array[0..$18-$11-1] of Byte;
  F18: TT;
  function dep_0051F254: Boolean;
  function dep_0051F270: Boolean;
  function dep_0051F4D4: Boolean;
end;
TL = class(TObject)
  function dep_00529B7C(P: Pointer; A, B: TN): Boolean;
end;
TY = class(TObject)
  procedure V0(const S: AnsiString; var X: Integer; Y: Integer); virtual;
end;
TX = class(TObject)
  Pad: array[0..$20-4-1] of Byte;
  F20: TL; F24: Integer; F28: TN;
  procedure V0(const S: AnsiString; X, Y: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_0052F560: Pointer;
  function dep_00530EBC(const S: AnsiString; A, B: TN): Boolean;
  function dep_00530EDC(const S: AnsiString; A: TN; B: TN): Boolean;
  function sub_005346AC(A, B: TN): Boolean;
end;
implementation
function TT.V0(O: TT): Boolean; begin Result := False; end;
procedure TT.V1; begin end; procedure TT.V2; begin end; procedure TT.V3; begin end;
procedure TT.V4; begin end; procedure TT.V5; begin end; procedure TT.V6; begin end; procedure TT.V7; begin end;
procedure TT.V8; begin end; procedure TT.V9; begin end;
function TT.V10(O: TT): Boolean; begin Result := False; end;
function TN.dep_0051F254: Boolean; begin Result := False; end;
function TN.dep_0051F270: Boolean; begin Result := False; end;
function TN.dep_0051F4D4: Boolean; begin Result := False; end;
function TL.dep_00529B7C(P: Pointer; A, B: TN): Boolean; begin Result := False; end;
procedure TY.V0(const S: AnsiString; var X: Integer; Y: Integer); begin end;
procedure TX.V0(const S: AnsiString; X, Y: Integer); begin end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F560: Pointer; begin Result := nil; end;
function TX.dep_00530EBC(const S: AnsiString; A, B: TN): Boolean; begin Result := False; end;
function TX.dep_00530EDC(const S: AnsiString; A: TN; B: TN): Boolean; begin Result := False; end;
const SAsg = ':='; SInv = 'Syntax error: Line: %d, Column: %d: Invalid type';
function TX.sub_005346AC(A, B: TN): Boolean;
begin
  Result := False;
  if dep_0052F5A8 and A.dep_0051F254 and B.dep_0051F270 then
  begin
    if A.F10 and 8 <> 0 then
    begin
      V0('Syntax error: Line: %d, Column: %d: Read only', 0, 0);
      Exit;
    end;
    if dep_00530EBC(SAsg, A, B) then
    begin
      if not dep_00530EDC(SAsg, A, B) then Exit;
      F28 := A;
    end
    else
    begin
      if not A.F18.V10(B.F18) then
      begin
        V0(SInv, 0, 0);
        Exit;
      end;
      if not A.dep_0051F4D4 and B.dep_0051F4D4 then
      begin
        V0(SInv, 0, 0);
        Exit;
      end;
      if not F20.dep_00529B7C(dep_0052F560, A, B) then Exit;
      F28 := A;
    end;
    Result := True;
  end;
end;
end.
