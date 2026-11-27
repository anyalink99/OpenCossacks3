unit GB005339C0;
interface
uses Types;
type
  TSet32 = set of 0..31;
  T18 = class(TObject)
    Pad0: array[0..$34-5] of Byte;
    F34: Integer;
    F38: Integer;
    F3C: Integer;
  end;
  TA = class(TObject)
    Pad0: array[0..$18-5] of Byte;
    F18: T18;
    function dep_0051F254: Boolean;
    function dep_0051F270: Boolean;
    function dep_0051F3C8: Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$28-5] of Byte;
    F28: TObject;
    procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
    function dep_0052F5A8: Boolean;
    function dep_00530E4C: TObject;
    function dep_00534C80: Boolean;
    function dep_00534C38: Boolean;
    function dep_00534CB4: Boolean;
    function dep_00530C48(P: Integer; S: TSet32; K: TObject; Z: Integer; const Pt: TPoint): TObject;
    function dep_00530E14(const V: Variant; X: TObject): TObject;
    function dep_0053464C(C, X: TObject): Boolean;
    function dep_00531628(C, X: TObject): Boolean;
    function dep_005332B4(C, X, L: TObject): Boolean;
    function dep_00534A98(P: Integer; X, L: TObject): Boolean;
    function dep_00533F48(A: TA; C: TObject; const Pt: TPoint): Boolean;
    function dep_00530F90(L: TObject): Boolean;
    function dep_00530E8C(L: TObject): Boolean;
    function sub_005339C0(A, B: TA): Boolean;
  end;
function dep_0051F560: TObject;
implementation
function dep_0051F560: TObject; begin Result := nil; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TA.dep_0051F270: Boolean; begin Result := False; end;
function TA.dep_0051F3C8: Boolean; begin Result := False; end;
procedure TX.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00530E4C: TObject; begin Result := nil; end;
function TX.dep_00534C80: Boolean; begin Result := False; end;
function TX.dep_00534C38: Boolean; begin Result := False; end;
function TX.dep_00534CB4: Boolean; begin Result := False; end;
function TX.dep_00530C48(P: Integer; S: TSet32; K: TObject; Z: Integer; const Pt: TPoint): TObject; begin Result := nil; end;
function TX.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TX.dep_0053464C(C, X: TObject): Boolean; begin Result := False; end;
function TX.dep_00531628(C, X: TObject): Boolean; begin Result := False; end;
function TX.dep_005332B4(C, X, L: TObject): Boolean; begin Result := False; end;
function TX.dep_00534A98(P: Integer; X, L: TObject): Boolean; begin Result := False; end;
function TX.dep_00533F48(A: TA; C: TObject; const Pt: TPoint): Boolean; begin Result := False; end;
function TX.dep_00530F90(L: TObject): Boolean; begin Result := False; end;
function TX.dep_00530E8C(L: TObject): Boolean; begin Result := False; end;
function TX.sub_005339C0(A, B: TA): Boolean;
const S = 'Syntax error: Line: %d, Column: %d: Invalid type';
var C, L1, L2, L3, L4, R1, R2, R3, D: TObject;
begin
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not A.dep_0051F254 then Exit;
  if not B.dep_0051F270 then Exit;
  if not A.dep_0051F3C8 then Exit;
  if not B.dep_0051F3C8 then Exit;
  if A.F18.F34 <> B.F18.F34 then
  begin
    V00(S, nil, 0);
    Exit;
  end;
  if A.F18.F38 <> B.F18.F38 then
  begin
    V00(S, nil, 0);
    Exit;
  end;
  if A.F18.F3C <> B.F18.F3C then
  begin
    V00(S, nil, 0);
    Exit;
  end;
  L1 := dep_00530E4C;
  L2 := dep_00530E4C;
  L3 := dep_00530E4C;
  L4 := dep_00530E4C;
  if not dep_00534C80 then Exit;
  if dep_00530C48(0, [7, 9, 14], dep_0051F560, 0, Point(-1, -1)) = nil then Exit;
  C := F28;
  R1 := dep_00530E14(A.F18.F34, dep_0051F560);
  R2 := dep_00530E14(A.F18.F38, dep_0051F560);
  R3 := dep_00530E14(1, dep_0051F560);
  if not dep_0053464C(C, R1) then Exit;
  if not dep_00530F90(L1) then Exit;
  if not dep_00530E8C(L2) then Exit;
  if not dep_00531628(C, R3) then Exit;
  if not dep_0053464C(C, F28) then Exit;
  if not dep_00530E8C(L1) then Exit;
  if not dep_005332B4(C, R2, L4) then Exit;
  if not dep_00530E8C(L3) then Exit;
  if not dep_00534A98(0, L2, L4) then Exit;
  if not dep_00533F48(A, C, Point(-1, -1)) then Exit;
  D := F28;
  if not dep_00533F48(B, C, Point(-1, -1)) then Exit;
  A := TA(F28);
  if not dep_0053464C(D, A) then Exit;
  if not dep_00534C38 then Exit;
  if not dep_00530F90(L2) then Exit;
  if not dep_00530E8C(L4) then Exit;
  if not dep_00534CB4 then Exit;
  Result := True;
end;
end.
