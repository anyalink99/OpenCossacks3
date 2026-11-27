unit GB00533D40;
interface
type
  TPt = record X, Y: Integer; end;
  T18 = class(TObject)
    Pad0: array[0..$34-5] of Byte;
    F34: Integer;
    F38: Integer;
  end;
  TA = class(TObject)
    F4: AnsiString;
    Pad0: array[0..$18-9] of Byte;
    F18: T18;
    function dep_0051F254: Boolean;
  end;
  TB = class(TObject)
    function dep_0051F270: Boolean;
  end;
  TF20 = class(TObject)
    function dep_0052D684(P, R3, R1, R2: TObject; B: TB): Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$20-5] of Byte;
    F20: TF20;
    function dep_0052F5A8: Boolean;
    function dep_00530E4C: TObject;
    function dep_00534C80: Boolean;
    function dep_00534CB4: Boolean;
    function dep_00530E14(const V: Variant; X: TObject): TObject;
    function dep_00532F0C(B: TB; X, L: TObject): Boolean;
    function dep_005332B4(B: TB; X, L: TObject): Boolean;
    function dep_00530F90(L: TObject): Boolean;
    function dep_00530E8C(L: TObject): Boolean;
    function dep_0052F560: TObject;
    function sub_00533D40(A: TA; B: TB; const P: TPt): Boolean;
  end;
function dep_0051F560: TObject;
function dep_0051F570: TObject;
implementation
function dep_0051F560: TObject; begin Result := nil; end;
function dep_0051F570: TObject; begin Result := nil; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TB.dep_0051F270: Boolean; begin Result := False; end;
function TF20.dep_0052D684(P, R3, R1, R2: TObject; B: TB): Boolean; begin Result := False; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00530E4C: TObject; begin Result := nil; end;
function TX.dep_00534C80: Boolean; begin Result := False; end;
function TX.dep_00534CB4: Boolean; begin Result := False; end;
function TX.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TX.dep_00532F0C(B: TB; X, L: TObject): Boolean; begin Result := False; end;
function TX.dep_005332B4(B: TB; X, L: TObject): Boolean; begin Result := False; end;
function TX.dep_00530F90(L: TObject): Boolean; begin Result := False; end;
function TX.dep_00530E8C(L: TObject): Boolean; begin Result := False; end;
function TX.dep_0052F560: TObject; begin Result := nil; end;
function TX.sub_00533D40(A: TA; B: TB; const P: TPt): Boolean;
var L1, L2: TObject;
begin
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not A.dep_0051F254 then Exit;
  if not B.dep_0051F270 then Exit;
  L1 := dep_00530E4C;
  L2 := dep_00530E4C;
  if not dep_00534C80 then Exit;
  if not dep_00532F0C(B, dep_00530E14(A.F18.F34, dep_0051F560), L2) then
  begin
    dep_00534CB4;
    Exit;
  end;
  if not dep_005332B4(B, dep_00530E14(A.F18.F38, dep_0051F560), L2) then
  begin
    dep_00534CB4;
    Exit;
  end;
  if not dep_00534CB4 then Exit;
  if not dep_00530F90(L1) then Exit;
  if not dep_00530E8C(L2) then Exit;
  if not F20.dep_0052D684(dep_0052F560, dep_00530E14(P.Y, dep_0051F560), dep_00530E14(P.X, dep_0051F560), dep_00530E14(A.F4, dep_0051F570), B) then Exit;
  if not dep_00530F90(L1) then Exit;
  if not dep_00530E8C(L1) then Exit;
  Result := True;
end;
end.
