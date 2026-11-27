unit GB007B3010;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
PSingle = ^Single;
TF14 = class(TObject)
  Pad0: array[0..$37] of Byte;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
end;
TItem = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: TF14;
  Pad1: array[0..$2F] of Byte;
  F48: TVec3;
  F54: TVec3;
  Pad2: array[0..$27] of Byte;
  F88: Single;
  F8C: Single;
end;
TV007B3010 = class(TObject)
  Pad0: array[0..$43] of Byte;
  F48: TVec3;
  function dep_007BEB14(It: TItem): Single;
  function dep_007B2568: Integer;
  function dep_007B257C(I: Integer): TItem;
  function sub_007B3010(Target: TItem; X: Single): TItem;
end;
var dep_008FC428: PSingle; dep_008FC834: PVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A31FC(const A: TVec3): Single;
procedure dep_004A328C(var A: TVec3);
function dep_004A3C30(const A: TVec3; F: Single): TVec3;
function dep_004A368C(const A: TVec3; F: Single): TVec3;
function dep_00510414(const A, B, C: TVec3; X: Single): Boolean;
implementation
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const A: TVec3): Single; begin Result := 0; end;
procedure dep_004A328C(var A: TVec3); begin end;
function dep_004A3C30(const A: TVec3; F: Single): TVec3; begin end;
function dep_004A368C(const A: TVec3; F: Single): TVec3; begin end;
function dep_00510414(const A, B, C: TVec3; X: Single): Boolean; begin Result := False; end;
function TV007B3010.dep_007BEB14(It: TItem): Single; begin Result := 0; end;
function TV007B3010.dep_007B2568: Integer; begin Result := 0; end;
function TV007B3010.dep_007B257C(I: Integer): TItem; begin Result := nil; end;
function TV007B3010.sub_007B3010(Target: TItem; X: Single): TItem;
var D, W, H, D0: Single; I: Integer; P, Dir, Side, Up: TVec3; It: TItem;
begin
  Result := nil;
  D0 := dep_007BEB14(Target);
  Dir := dep_004A2504(Target.F48, F48);
  if dep_004A31FC(Dir) > dep_008FC428^ then
    dep_004A328C(Dir)
  else
    Dir := dep_008FC834^;
  for I := 0 to dep_007B2568 - 1 do
  begin
    It := dep_007B257C(I);
    D := dep_007BEB14(It);
    if D < D0 then
    begin
      Up := It.F54;
      Side := dep_004A3C30(Up, Pi / 2);
      W := (It.F14.F40 - It.F14.F3C) * It.F88;
      H := (It.F14.F48 - It.F14.F44) * It.F8C;
      P := It.F48;
      if dep_00510414(F48, Dir, P, X) then begin Result := It; Exit; end;
      P := dep_004A2338(dep_004A2338(P, dep_004A368C(Side, W / 2)), dep_004A368C(Up, H / 2));
      if dep_00510414(F48, Dir, P, X) then begin Result := It; Exit; end;
      P := dep_004A2504(P, dep_004A368C(Up, H));
      if dep_00510414(F48, Dir, P, X) then begin Result := It; Exit; end;
      P := dep_004A2504(P, dep_004A368C(Side, W));
      if dep_00510414(F48, Dir, P, X) then begin Result := It; Exit; end;
      P := dep_004A2338(P, dep_004A368C(Up, H));
      if dep_00510414(F48, Dir, P, X) then begin Result := It; Exit; end;
    end;
  end;
end;
end.
