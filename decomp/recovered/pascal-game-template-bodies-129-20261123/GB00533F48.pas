unit GB00533F48;
interface
type
  TSet8 = set of 0..7;
  T18 = class(TObject)
    Pad0: array[0..$34-5] of Byte;
    F34: Integer;
    Pad1: array[0..$3C-$38-1] of Byte;
    F3C: Integer;
  end;
  TA = class(TObject)
    Pad0: array[0..$18-5] of Byte;
    F18: T18;
    function dep_0051F254: Boolean;
    function dep_0051F3C8: Boolean;
  end;
  TB = class(TObject)
    function dep_0051F270: Boolean;
    function dep_0051F4A8: Boolean;
  end;
  TF20 = class(TObject)
    function dep_00529FD4(P: TObject; A: TA): Boolean;
    function dep_0052A19C(P: TObject; X: TObject; Y: Integer): Boolean;
    function dep_0052A34C(P: TObject; X: TObject): Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$12-5] of Byte;
    F12: TSet8;
    Pad1: array[0..$20-$13-1] of Byte;
    F20: TF20;
    Pad2: array[0..3] of Byte;
    F28: TObject;
    procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
    function dep_0052F5A8: Boolean;
    function dep_00530EBC(const S: AnsiString; A: TA; B: TB): Boolean;
    function dep_00530EDC(const S: AnsiString; A: TA; B: TB): Boolean;
    procedure dep_00533D40(A: TA; B: TB; N: Integer);
    function dep_0052F560: TObject;
    function dep_00530E14(const V: Variant; X: TObject): TObject;
    function dep_00530D0C(X: Integer; A: TA): Boolean;
    function sub_00533F48(A: TA; B: TB; N: Integer): Boolean;
  end;
function dep_0051F560: TObject;
implementation
function dep_0051F560: TObject; begin Result := nil; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TA.dep_0051F3C8: Boolean; begin Result := False; end;
function TB.dep_0051F270: Boolean; begin Result := False; end;
function TB.dep_0051F4A8: Boolean; begin Result := False; end;
function TF20.dep_00529FD4(P: TObject; A: TA): Boolean; begin Result := False; end;
function TF20.dep_0052A19C(P: TObject; X: TObject; Y: Integer): Boolean; begin Result := False; end;
function TF20.dep_0052A34C(P: TObject; X: TObject): Boolean; begin Result := False; end;
procedure TX.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00530EBC(const S: AnsiString; A: TA; B: TB): Boolean; begin Result := False; end;
function TX.dep_00530EDC(const S: AnsiString; A: TA; B: TB): Boolean; begin Result := False; end;
procedure TX.dep_00533D40(A: TA; B: TB; N: Integer); begin end;
function TX.dep_0052F560: TObject; begin Result := nil; end;
function TX.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TX.dep_00530D0C(X: Integer; A: TA): Boolean; begin Result := False; end;
function TX.sub_00533F48(A: TA; B: TB; N: Integer): Boolean;
const SB = '[]';
begin
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not A.dep_0051F254 then Exit;
  if not B.dep_0051F270 then Exit;
  if dep_00530EBC(SB, A, B) then
  begin
    if dep_00530EDC(SB, A, B) then
      Result := True;
  end
  else if A.dep_0051F3C8 then
  begin
    if not B.dep_0051F4A8 then
      V00('Syntax error: Line: %d, Column: %d: Integer expected', nil, 0)
    else
    begin
      if 0 in F12 then
        dep_00533D40(A, B, N);
      if F20.dep_00529FD4(dep_0052F560, A) then
      begin
        if A.F18.F34 <> 0 then
          if not F20.dep_0052A19C(dep_0052F560, dep_00530E14(-A.F18.F34, dep_0051F560), A.F18.F3C) then Exit;
        if F20.dep_0052A19C(dep_0052F560, B, A.F18.F3C) then
          if dep_00530D0C(A.F18.F3C, A) then
            if F20.dep_0052A34C(dep_0052F560, F28) then
              Result := True;
      end;
    end;
  end;
end;
end.
