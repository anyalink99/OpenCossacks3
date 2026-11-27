unit GB00519484;
interface
type
  TObj = class(TObject)
    function dep_0051F2C8: Boolean;
  end;
  T24 = class(TObject)
    F4: Integer;
    F8: Integer;
  end;
  TP = class(TObject)
    Pad0: array[0..$24-5] of Byte;
    F24: T24;
    function dep_00517DB4(K: Byte): Boolean;
    function dep_00519134(K: Byte): Boolean;
  end;
  TX = class(TObject)
    function dep_0051FCB0(N: Integer): TObject;
    function dep_00519638(P1: TP; P2: TX; var L: TObj; var V: Variant): Boolean;
    function sub_00519484(P1: TP; P2: TX; P3: Integer): TObject;
  end;
  TC005191FC = class(TX)
    procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
    procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
    procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
    procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
    function V3C(X, A, B: Integer; R: TObject): TObject; virtual;
  end;
  TC0051F048 = class(TX)
    procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
    procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
    procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
    procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
    function V3C(X, C, A, B: Integer; R: TObject): TObject; virtual;
  end;
implementation
const dep_00519634: Integer = 0;
function TObj.dep_0051F2C8: Boolean; begin Result := False; end;
function TP.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function TP.dep_00519134(K: Byte): Boolean; begin Result := False; end;
procedure TC005191FC.V00; begin end; procedure TC005191FC.V04; begin end; procedure TC005191FC.V08; begin end; procedure TC005191FC.V0C; begin end;
procedure TC005191FC.V10; begin end; procedure TC005191FC.V14; begin end; procedure TC005191FC.V18; begin end; procedure TC005191FC.V1C; begin end;
procedure TC005191FC.V20; begin end; procedure TC005191FC.V24; begin end; procedure TC005191FC.V28; begin end; procedure TC005191FC.V2C; begin end;
procedure TC005191FC.V30; begin end; procedure TC005191FC.V34; begin end; procedure TC005191FC.V38; begin end;
function TC005191FC.V3C(X, A, B: Integer; R: TObject): TObject; begin Result := nil; end;
procedure TC0051F048.V00; begin end; procedure TC0051F048.V04; begin end; procedure TC0051F048.V08; begin end; procedure TC0051F048.V0C; begin end;
procedure TC0051F048.V10; begin end; procedure TC0051F048.V14; begin end; procedure TC0051F048.V18; begin end; procedure TC0051F048.V1C; begin end;
procedure TC0051F048.V20; begin end; procedure TC0051F048.V24; begin end; procedure TC0051F048.V28; begin end; procedure TC0051F048.V2C; begin end;
procedure TC0051F048.V30; begin end; procedure TC0051F048.V34; begin end; procedure TC0051F048.V38; begin end;
function TC0051F048.V3C(X, C, A, B: Integer; R: TObject): TObject; begin Result := nil; end;
function TX.dep_0051FCB0(N: Integer): TObject; begin Result := nil; end;
function TX.dep_00519638(P1: TP; P2: TX; var L: TObj; var V: Variant): Boolean; begin Result := False; end;
function TX.sub_00519484(P1: TP; P2: TX; P3: Integer): TObject;
var
  A, B: Integer;
  L: TObj;
  V: Variant;
  R: TObject;
begin
  if P2 = nil then P2 := Self;
  Result := nil;
  if P1.dep_00517DB4(5) then
    Result := P2.dep_0051FCB0(P1.F24.F8)
  else if P1.dep_00519134($1C) and P1.dep_00517DB4($10) and dep_00519638(P1, P2, L, V) and L.dep_0051F2C8 then
  begin
    A := V;
    if P1.dep_00517DB4($15) and dep_00519638(P1, P2, L, V) and L.dep_0051F2C8 then
    begin
      B := V;
      if (A <= B) and P1.dep_00517DB4($11) and P1.dep_00519134(3) then
      begin
        R := sub_00519484(P1, P2, 0);
        if R <> nil then
          if P2 is TC005191FC then
            Result := TC005191FC(P2).V3C(P3, A, B, R)
          else if P2 is TC0051F048 then
            Result := TC0051F048(P2).V3C(P3, dep_00519634, A, B, R);
      end;
    end;
  end;
end;
end.
