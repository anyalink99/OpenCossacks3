unit GB007A8124;
//sym=TS.sub_007A8124
interface
type
TVec3 = record X, Y, Z: Single; end;
TWS = set of (w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15);
T8 = class(TObject)
  Pad0: array[0..$26-5] of Byte;
  F26: Boolean;
end;
TC8 = class(TObject)
  F4: Integer;
  F8: T8;
end;
T44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TOb = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  Pad1: array[0..$C8-$48-1] of Byte;
  FC8: TC8;
  function dep_007C7EAC: Boolean;
end;
TS = class(TObject)
  Pad0: array[0..$21C-5] of Byte;
  F21C: Single;
  Pad1: array[0..$26C-$220-1] of Byte;
  F26C: Boolean;
  Pad2: array[0..$29C-$26D-1] of Byte;
  F29C: TWS;
  Pad3: array[0..$2F0-$29E-1] of Byte;
  F2F0: TOb;
  F2F4: TVec3;
  F300: TVec3;
  F30C: TVec3;
  Pad4: array[0..$3A8-$318-1] of Byte;
  F3A8: Single;
  procedure dep_007AE178;
  procedure sub_007A8124(DT: Double);
end;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_0050FD4C(const A, B: TVec3): Boolean;
implementation
function T44.dep_00890D28: TVec3; begin end;
function TOb.dep_007C7EAC: Boolean; begin Result := False; end;
procedure TS.dep_007AE178; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin Result := False; end;
procedure TS.sub_007A8124(DT: Double);
var Y: Single; V: TVec3;
begin
  if (F2F0 <> nil) and (F2F0.dep_007C7EAC or F2F0.FC8.F8.F26) then
  begin
    V := F300;
    V.Y := 0;
    dep_004A328C(V);
    dep_007AE178;
    dep_004A35D4(V, -F3A8);
    F30C := dep_004A2338(F30C, V);
    if DT > 1 then DT := 1;
    Y := F30C.Y;
    F30C := dep_004A2C00(F30C, F2F0.F44.dep_00890D28, DT);
    F30C.Y := Y;
    if (w8 in F29C) and not F26C then
    begin
      F300 := dep_004A2C00(F300, F2F4, DT * F21C);
      if dep_0050FD4C(F300, F2F4) then F29C := F29C - [w8];
    end;
    F30C := dep_004A2504(F30C, V);
  end
  else
  begin
    F2F0 := nil;
    F3A8 := -1;
  end;
end;
end.
