unit GB0073486C;
interface
type
TVec3 = record X, Y, Z: Single; end;
{$A1}
TP = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Boolean;
  Pad1: array[0..$A3-$61-1] of Byte;
  FA3, FA4: Boolean;
  Pad2: array[0..$B8-$A5-1] of Byte;
  FB8, FB9, FBA, FBB, FBC, FBD: Boolean;
  Pad3: array[0..$144-$BE-1] of Byte;
  F144, F145: Boolean;
  Pad4: array[0..$16C-$146-1] of Byte;
  F16C: Boolean;
  Pad5: array[0..2] of Byte;
  F170, F174, F178: Single;
  procedure dep_007BFF00(const A, B: TVec3);
  procedure dep_007BFED8(const A, B: TVec3);
  procedure dep_007BDF18(S: Single);
  procedure dep_007B5430(B: Boolean);
  procedure dep_007B7D4C(const A: TVec3);
end;
{$A8}
TQ = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
end;
TA = class(TObject)
  function dep_005B4170: Integer;
  function dep_005B4134(X, Y: Single): TVec3;
  function dep_005B412C: TVec3;
  function dep_005B4110(X, Y: Single): Single;
  function dep_005B4148: Single;
  procedure dep_005B3E6C;
  procedure dep_005B3E78;
  function dep_005B40E4: Boolean;
end;
TV = class(TObject)
  Pad0: array[0..$13C-5] of Byte;
  F13C: Integer;
  F140, F144: Single;
  procedure dep_00734250(A: TA; var P: TP; var Q: TQ);
  function sub_0073486C(A: TA): Boolean;
end;
implementation
procedure TP.dep_007BFF00(const A, B: TVec3); begin end;
procedure TP.dep_007BFED8(const A, B: TVec3); begin end;
procedure TP.dep_007BDF18(S: Single); begin end;
procedure TP.dep_007B5430(B: Boolean); begin end;
procedure TP.dep_007B7D4C(const A: TVec3); begin end;
function TA.dep_005B4170: Integer; begin Result := 0; end;
function TA.dep_005B4134(X, Y: Single): TVec3; begin end;
function TA.dep_005B412C: TVec3; begin end;
function TA.dep_005B4110(X, Y: Single): Single; begin Result := 0; end;
function TA.dep_005B4148: Single; begin Result := 0; end;
procedure TA.dep_005B3E6C; begin end;
procedure TA.dep_005B3E78; begin end;
function TA.dep_005B40E4: Boolean; begin Result := False; end;
procedure TV.dep_00734250(A: TA; var P: TP; var Q: TQ); begin end;
function TV.sub_0073486C(A: TA): Boolean;
var P: TP; Q: TQ; V1, V2, V3: TVec3;
begin
  Result := False;
  dep_00734250(A, P, Q);
  if P = nil then Exit;
  Q.F4C := A.dep_005B4170;
  if F13C > 0 then
  begin
    V1 := A.dep_005B4134(F140, F144);
    V2 := A.dep_005B4134(F140, F144);
    P.dep_007BFF00(V1, V2);
    V1 := A.dep_005B4134(F140, F144);
    V2 := A.dep_005B4134(F140, F144);
    P.dep_007BFED8(V1, V2);
    P.dep_007BDF18(A.dep_005B4110(F140, F144));
  end
  else
  begin
    V1 := A.dep_005B412C;
    V2 := A.dep_005B412C;
    P.dep_007BFF00(V1, V2);
    V1 := A.dep_005B412C;
    V2 := A.dep_005B412C;
    P.dep_007BFED8(V1, V2);
    P.dep_007BDF18(A.dep_005B4148);
  end;
  A.dep_005B3E6C;
  P.dep_007B5430(A.dep_005B40E4);
  P.FBA := A.dep_005B40E4;
  P.FBB := A.dep_005B40E4;
  P.FBC := A.dep_005B40E4;
  P.FBD := A.dep_005B40E4;
  P.FA3 := A.dep_005B40E4;
  P.FA4 := A.dep_005B40E4;
  P.FB8 := A.dep_005B40E4;
  P.FB9 := A.dep_005B40E4;
  P.F60 := A.dep_005B40E4;
  P.F144 := A.dep_005B40E4;
  P.F145 := A.dep_005B40E4;
  P.F16C := A.dep_005B40E4;
  A.dep_005B3E78;
  if F13C > 0 then
  begin
    if P.F16C then
    begin
      P.F178 := A.dep_005B4110(F140, F144);
      P.F170 := A.dep_005B4110(F140, F144);
      P.F174 := A.dep_005B4110(F140, F144);
    end;
    V3 := A.dep_005B4134(F140, F144);
    P.dep_007B7D4C(V3);
  end
  else
  begin
    if P.F16C then
    begin
      P.F178 := A.dep_005B4148;
      P.F170 := A.dep_005B4148;
      P.F174 := A.dep_005B4148;
    end;
    V3 := A.dep_005B412C;
    P.dep_007B7D4C(V3);
  end;
  Result := True;
end;
end.
