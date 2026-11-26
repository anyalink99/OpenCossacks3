unit GB0051A3D4;
interface
type
TE = (e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e21,e22,e23,e24,e25,e26,e27,e28,e29,e30,e31);
TS = set of TE;
TR8 = record A, B: Integer; end;
TY = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
end;
TD00520980 = class(TY)
  constructor dep_00520980(P: TObject; const L: TR8);
end;
TD00520980C = class of TD00520980;
TX = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11(O: TY); virtual;
  function dep_0051FCA4(P: TObject): TObject;
  function sub_0051A3D4(P: TY; Q: Integer; A: Integer): TY;
end;
var dep_0051EE74: TD00520980C;
procedure dep_00423680(A, B: Integer; var R: TR8; C: TS; S: TObject; Q, D: Integer);
implementation
procedure TY.V0; begin end;
procedure TY.V1; begin end;
procedure TY.V2; begin end;
procedure TY.V3; begin end;
procedure TY.V4; begin end;
procedure TY.V5; begin end;
procedure TY.V6; begin end;
procedure TY.V7; begin end;
procedure TY.V8; begin end;
constructor TD00520980.dep_00520980(P: TObject; const L: TR8); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11(O: TY); begin end;
function TX.dep_0051FCA4(P: TObject): TObject; begin Result := nil; end;
procedure dep_00423680(A, B: Integer; var R: TR8; C: TS; S: TObject; Q, D: Integer); begin end;
function TX.sub_0051A3D4(P: TY; Q: Integer; A: Integer): TY;
var L: TR8;
begin
  if dep_0051FCA4(P) <> nil then P := nil
  else begin
    dep_00423680(0, 0, L, [e7, e8], Self, Q, A);
    P := dep_0051EE74.dep_00520980(P, L);
    if P <> nil then begin
      P.V8;
      V11(P);
    end;
  end;
  Result := P;
end;
end.
