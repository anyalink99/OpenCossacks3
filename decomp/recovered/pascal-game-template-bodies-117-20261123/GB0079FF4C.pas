unit GB0079FF4C;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
T14 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..3] of Byte;
  F18: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
  Pad1: array[0..$48-$18-1] of Byte;
  F48: Single;
  Pad2: array[0..3] of Byte;
  F50: Single;
  Pad3: array[0..$88-$54-1] of Byte;
  F88: Single;
  F8C: Single;
  Pad4: array[0..$A4-$90-1] of Byte;
  FA4: Boolean;
  Pad5: array[0..$DC-$A5-1] of Byte;
  FDC: Integer;
  Pad6: array[0..$E8-$E0-1] of Byte;
  FE8: TVec3;
  FF4: Single;
  FF8: TVec3;
  function dep_007BED44: Single;
  function dep_007BF7F0(A, B, C: Single): Byte;
end;
TX = class(TObject)
  F4: Single;
  function dep_0079F9FC(const R, V: TVec3; P: TA; var O: TA): Boolean;
  procedure dep_0079FD94(P: TA);
  function sub_0079FF4C(P1, P2: TA; V: TVec3; Depth: Integer): Boolean;
end;
var
  dep_008FC6BC: PVec3;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; A: Single);
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_0050DBF0(A, B: Single): Single;
function dep_004A6520(A: Single): Single;
function dep_004A64E4(A: Single): Single;
implementation
function TA.dep_007BED44: Single; begin Result := 0; end;
function TA.dep_007BF7F0(A, B, C: Single): Byte; begin Result := 0; end;
function TX.dep_0079F9FC(const R, V: TVec3; P: TA; var O: TA): Boolean; begin Result := False; end;
procedure TX.dep_0079FD94(P: TA); begin end;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; A: Single); begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_0050DBF0(A, B: Single): Single; begin Result := 0; end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
function TX.sub_0079FF4C(P1, P2: TA; V: TVec3; Depth: Integer): Boolean;
var
  A1, A2, B1, B2: Single;
  Order: array[0..3] of Byte;
  R, W, Save, NV: TVec3;
  A: array[0..3] of TA;
  I: Integer;
begin
  Result := False;
  if P2 = nil then Exit;
  for I := 0 to 3 do A[I] := nil;
  if not P2.FA4 then
    with P2.F14 do
    begin
      A1 := F10 * P2.F88;
      A2 := F18 * P2.F8C;
    end
  else
  begin
    A1 := P2.dep_007BED44 * 2;
    A2 := A1;
  end;
  if not P1.FA4 then
    with P1.F14 do
    begin
      B1 := F10 * P1.F88;
      B2 := F18 * P1.F8C;
    end
  else
  begin
    B1 := P1.dep_007BED44 * 2;
    B2 := B1;
  end;
  W := V;
  dep_004A3A84(W, dep_008FC6BC^, Pi / 2);
  Order[0] := P2.dep_007BF7F0(P1.F48, P1.F50, 30);
  case Order[0] of
    1: begin Order[1] := 3; Order[2] := 2; Order[3] := 0; end;
    3: begin Order[1] := 1; Order[2] := 2; Order[3] := 0; end;
    0: begin Order[1] := 2; Order[2] := 1; Order[3] := 3; end;
    2: begin Order[1] := 0; Order[2] := 1; Order[3] := 3; end;
  end;
  for I := 0 to 3 do
  begin
    case Order[I] of
      1: R := dep_004A2338(P2.FE8, dep_004A368C(W, -(A1 / 2 + B1 / 2 + F4)));
      3: R := dep_004A2338(P2.FE8, dep_004A368C(W, A1 / 2 + B1 / 2 + F4));
      0: R := dep_004A2338(P2.FE8, dep_004A368C(V, -(A2 + F4)));
      2: R := dep_004A2338(P2.FE8, dep_004A368C(V, B2 + F4));
    end;
    if dep_0079F9FC(R, V, P1, A[I]) then
    begin
      P1.FE8 := R;
      P1.FF4 := dep_004A6520(dep_0050DBF0(-V.X, -V.Z));
      P1.FF8 := W;
      dep_0079FD94(P1);
      P1.FDC := 0;
      Result := True;
      Exit;
    end;
  end;
  case Order[0] of
    1: R := dep_004A2338(P2.FE8, dep_004A368C(W, -(A1 / 2 + B1 / 2 + F4)));
    3: R := dep_004A2338(P2.FE8, dep_004A368C(W, A1 / 2 + B1 / 2 + F4));
    0: R := dep_004A2338(P2.FE8, dep_004A368C(V, -(A2 + F4)));
    2: R := dep_004A2338(P2.FE8, dep_004A368C(V, B2 + F4));
  end;
  Save := P1.FE8;
  for I := 0 to 3 do
  begin
    case Order[I] of
      1: R := dep_004A2338(P2.FE8, dep_004A368C(W, -(A1 / 2 + B1 / 2 + F4)));
      3: R := dep_004A2338(P2.FE8, dep_004A368C(W, A1 / 2 + B1 / 2 + F4));
      0: R := dep_004A2338(P2.FE8, dep_004A368C(V, -(A2 + F4)));
      2: R := dep_004A2338(P2.FE8, dep_004A368C(V, B2 + F4));
    end;
    P1.FE8 := R;
    if (A[I] <> nil) and (Depth + 1 < 3) then
    begin
      NV.X := -Sin(dep_004A64E4(A[I].FF4));
      NV.Y := 0;
      NV.Z := -Cos(dep_004A64E4(A[I].FF4));
      W := NV;
      dep_004A3A84(W, dep_008FC6BC^, Pi / 2);
      if sub_0079FF4C(P1, A[I], NV, Depth + 1) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;
end.
