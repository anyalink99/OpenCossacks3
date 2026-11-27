unit GB00534818;
interface
type
TA = class;
TL = class(TObject)
  function dep_0051F980: Integer;
  function dep_0051F958(I: Integer): TA;
end;
TA = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TL;
  function dep_0051F254: Boolean;
  function dep_0051F270: Boolean;
  function dep_0051F3F4: Boolean;
end;
TV00534818 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TA;
  procedure V0(const S: AnsiString; A, B: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_00530EBC(const S: AnsiString; A, B: TA): Boolean;

  function dep_00534210(A, B: TA): Boolean;
  function dep_0053464C(A, B: TA): Boolean;
  function sub_00534818(A, B: TA): Boolean;
end;
function dep_00530EDC(O: TObject; const S: AnsiString; A, B: TA): Boolean;
const SAssign = ':=';
implementation
procedure TV00534818.V0(const S: AnsiString; A, B: Integer); begin end;
function TL.dep_0051F980: Integer; begin Result := 0; end;
function TL.dep_0051F958(I: Integer): TA; begin Result := nil; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TA.dep_0051F270: Boolean; begin Result := False; end;
function TA.dep_0051F3F4: Boolean; begin Result := False; end;
function TV00534818.dep_0052F5A8: Boolean; begin Result := False; end;
function TV00534818.dep_00530EBC(const S: AnsiString; A, B: TA): Boolean; begin Result := False; end;
function dep_00530EDC(O: TObject; const S: AnsiString; A, B: TA): Boolean; begin Result := False; end;
function TV00534818.dep_00534210(A, B: TA): Boolean; begin Result := False; end;
function TV00534818.dep_0053464C(A, B: TA): Boolean; begin Result := False; end;
function TV00534818.sub_00534818(A, B: TA): Boolean;
var I: Integer; L: TA; C: TA;
begin
  Result := False;
  if dep_0052F5A8 and A.dep_0051F254 and B.dep_0051F270 and A.dep_0051F3F4 and B.dep_0051F3F4 then begin
    if B.F18 <> A.F18 then begin
      V0('Syntax error: Line: %d, Column: %d: Invalid type', 0, 0);
      Exit;
    end;
    if dep_00530EBC(SAssign, TA(Integer(A) * 1), B) then begin
      if not dep_00530EDC(Self, SAssign, A, B) then Exit;
    end else begin
      for I := 0 to A.F18.dep_0051F980 - 1 do begin
        C := A.F18.dep_0051F958(I);
        if C.dep_0051F254 then begin
          if not dep_00534210(A, C) then Exit;
          L := F28;
          if not dep_00534210(B, C) then Exit;
          C := F28;
          if not dep_0053464C(L, C) then Exit;
        end;
      end;
    end;
    Result := True;
  end;
end;
end.
