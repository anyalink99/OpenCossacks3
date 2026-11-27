unit GB00797218;
interface
uses GC00797218;
type
TPt = record X, Y: Integer; end;
TPts = array[0..1023] of TPt;
PPts = ^TPts;
T5C = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
end;
T4a = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
T4 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T4a;
end;
T10 = class(TObject)
  F4: T4;
end;
T14 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TOb = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
  Pad1: array[0..$70-$18-1] of Byte;
  F70: TVec3;
  Pad2: array[0..$E4-$7C-1] of Byte;
  FE4: Integer;
  FE8: TVec3;
  procedure dep_00791DE8;
  function dep_007B4F58(B: Byte): TVec3;
end;
T34 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
  F14: Byte;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TOb;
end;
TB4 = class(TObject)
  F4, F8: Integer;
end;
TFC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10, F14, F18, F1C: Integer;
  Pad1: array[0..$34-$20-1] of Byte;
  F34: PPts;
  function dep_0085DDF0: Boolean;
end;
T38 = class(TObject)
  F4: TB4;
  Pad0: array[0..3] of Byte;
  FC: TFC;
  function dep_0084A958(X, Y: Integer): Boolean;
end;
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec3;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24: Boolean;
  Pad2: array[0..2] of Byte;
  F28: TVec3;
  F34: T34;
  F38: T38;
  function dep_0079DF90(const C, E: TVec3; P: T34): Single;
  function dep_0079D224(const V: TVec3): Boolean;
  function dep_0079DEB0(A: T38; const C, P: TVec3; var D, F: TVec3): Boolean;
  procedure sub_00797218;
end;
function dep_0050FBB4(X, A, B: Single): Boolean;
function dep_004A6AA0(X: Single): Integer;
procedure dep_004A21B4(var V: TVec3; const S: TVec3);
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A6530(X: Single): Single;
function dep_004A65BC(X: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
procedure dep_004A23F8(var V: TVec3; const W: TVec3);
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
procedure dep_004A22F4(var V: TVec3; X, Y, Z: Single);
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3;
implementation
procedure TOb.dep_00791DE8; begin end;
function TOb.dep_007B4F58(B: Byte): TVec3; begin end;
function T34.dep_0079AF6C: Integer; begin Result := 0; end;
function T34.dep_0079AF38(I: Integer): TOb; begin Result := nil; end;
function TFC.dep_0085DDF0: Boolean; begin Result := False; end;
function T38.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
function TS.dep_0079DF90(const C, E: TVec3; P: T34): Single; begin Result := 0; end;
function TS.dep_0079D224(const V: TVec3): Boolean; begin Result := False; end;
function TS.dep_0079DEB0(A: T38; const C, P: TVec3; var D, F: TVec3): Boolean; begin Result := False; end;
function dep_0050FBB4(X, A, B: Single): Boolean; begin Result := False; end;
function dep_004A6AA0(X: Single): Integer; begin Result := 0; end;
procedure dep_004A21B4(var V: TVec3; const S: TVec3); begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_004A6530(X: Single): Single; begin Result := 0; end;
function dep_004A65BC(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A23F8(var V: TVec3; const W: TVec3); begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
procedure dep_004A22F4(var V: TVec3; X, Y, Z: Single); begin end;
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3; begin end;
procedure TS.sub_00797218;
var
  Sum, Ang, HW, HH, Dist1, Dist2: Single;
  P: TPt;
  W, H, Cnt: Integer;
  A, B, C, D, E, F: TVec3;
  I: Integer;
  O: TOb;
begin
  while False and (@P = nil) do ;
  W := F38.F4.F4;
  H := F38.F4.F8;
  HW := W / Sqrt(F34.F10.F4.F34.F5C.F14);
  HH := H / Sqrt(F34.F10.F4.F34.F5C.F14);
  if dep_0050FBB4(F28.X, -HW / 2, HW / 2) and dep_0050FBB4(F28.Z, -HH / 2, HH / 2) then
  begin
    dep_004A6AA0(2 * F28.Z);
    dep_004A6AA0(2 * F28.X);
    dep_004A21B4(C, dep_008F4A98);
    dep_004A21B4(A, dep_008F4A98);
    Sum := 0;
    Cnt := 0;
    for I := 0 to F34.dep_0079AF6C - 1 do
    begin
      O := F34.dep_0079AF38(I);
      O.dep_00791DE8;
      O.FE4 := O.F14.F10;
      Ang := dep_004A6520(dep_004A67B8(dep_004A3528(dep_008F4A80, O.F70)));
      B := dep_004A2A60(O.F70, dep_008F4A80);
      if B.Y >= 0 then Ang := 360 - Ang;
      Sum := Sum + Ang;
      O.FE8 := O.dep_007B4F58(F34.F14);
      dep_004A23F8(C, O.FE8);
      dep_004A23F8(A, O.F70);
      Inc(Cnt);
    end;
    Sum := Sum / Cnt;
    dep_004A6530(Sum);
    if dep_004A31FC(A) > 1e-6 then dep_004A328C(A) else A := dep_008F4A68;
    dep_004A35D4(C, 1 / Cnt);
    E := dep_004A2504(F28, C);
    E.Y := 0;
    if dep_004A31FC(E) < 1e-6 then E := dep_008F4A68;
    D := dep_004A3308(dep_004A2504(F28, C));
    Dist1 := dep_0079DF90(C, E, F34);
    if not dep_0079D224(F28) then
    begin
      F10 := dep_004A3308(E);
      Exit;
    end;
    if not dep_0079D224(C) then
    begin
      F10 := dep_004A3308(E);
      Exit;
    end;
    if dep_0079DEB0(F38, C, F28, D, F) then
    begin
      P.X := dep_004A6AA0(2 * C.X) + W div 2;
      P.Y := dep_004A6AA0(2 * C.Z) + H div 2;
      F38.FC.F10 := P.X;
      F38.FC.F14 := P.Y;
      P.X := dep_004A6AA0(2 * F28.X) + W div 2;
      P.Y := dep_004A6AA0(2 * F28.Z) + H div 2;
      F38.FC.F18 := P.X;
      F38.FC.F1C := P.Y;
      if F38.dep_0084A958(F38.FC.F10, F38.FC.F14) and F38.dep_0084A958(F38.FC.F18, F38.FC.F1C) then
      begin
        if F38.FC.dep_0085DDF0 then
        begin
          with F38.FC do
          begin
            dep_004A22F4(D, F34^[FC - 1].X, 0, F34^[FC - 1].Y);
            dep_004A22F4(F, F34^[FC - 2].X, 0, F34^[FC - 2].Y);
          end;
          E := dep_004A2504(D, F);
        end
        else
        begin
          if dep_004A31FC(E) > 1e-6 then F10 := dep_004A3308(E) else F10 := dep_008F4A68;
          Exit;
        end;
      end
      else
      begin
        if dep_004A31FC(E) > 1e-6 then F10 := dep_004A3308(E) else F10 := dep_008F4A68;
        Exit;
      end;
    end;
    if dep_004A31FC(E) < 1e-5 then
    begin
      F10 := dep_008F4A68;
      Exit;
    end;
    Dist2 := dep_004A31FC(dep_004A2504(F28, C));
    dep_004A328C(E);
    Ang := dep_004A6520(dep_004A67B8(dep_004A3528(dep_008F4A80, E)));
    B := dep_004A2A60(E, dep_008F4A80);
    if B.Y >= 0 then Ang := 360 - Ang;
    F24 := Abs(dep_004A65BC(Sum - Ang)) > 90;
    if Dist2 > Dist1 then
      F10 := E
    else
    begin
      F10 := A;
      if F24 then dep_004A35D4(F10, -1);
      F10 := dep_004A27D0(E, F10, Dist2 / Dist1, 1 - Dist2 / Dist1);
      dep_004A328C(F10);
    end;
  end;
end;
end.
