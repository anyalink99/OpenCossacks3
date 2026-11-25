unit GB007A9228;
interface
type
TVec3 = array[0..2] of Single;
PVec3 = ^TVec3;
{$A1}
TC = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TX = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TC;
  Pad1: array[0..$4C-$48-1] of Byte;
  F4C: TC;
  Pad2: array[0..$114-$50-1] of Byte;
  F114: Boolean;
  Pad3: array[0..$164-$115-1] of Byte;
  F164: Boolean;
  Pad4: array[0..$1C9-$165-1] of Byte;
  F1C9: Boolean;
  F1CA: Boolean;
  F1CB: Boolean;
  Pad5: array[0..$2F0-$1CC-1] of Byte;
  F2F0: Integer;
  F2F4: TVec3;
  procedure dep_007AB6BC;
  procedure sub_007A9228(Dt: Single);
end;
{$A8}
var
  dep_008FC834: PVec3;
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A35D4(var V: TVec3; F: Single);
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3);
function dep_004A3264(const V: TVec3): Single;
procedure dep_004A328C(var V: TVec3);
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A67B8(A: Single): Single;
function dep_004A6E64(A, Lo, Hi: Single): Single;
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single);
function dep_004A64E4(A: Single): Extended;
function dep_004A368C(const V: TVec3; F: Single): TVec3;
implementation
function TC.dep_00890D28: TVec3; begin end;
procedure TC.dep_00890D00(const V: TVec3); begin end;
procedure TX.dep_007AB6BC; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3); begin end;
function dep_004A3264(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A6E64(A, Lo, Hi: Single): Single; begin Result := 0; end;
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single); begin end;
function dep_004A64E4(A: Single): Extended; begin Result := 0; end;
function dep_004A368C(const V: TVec3; F: Single): TVec3; begin end;
procedure TX.sub_007A9228(Dt: Single);
var
  A, Len: Single;
  P, Dir, Ax, R: TVec3;
begin
  if F114 or F164 or F1C9 or F1CA or F1CB then Exit;
  P := F44.dep_00890D28;
  Dir := P;
  Len := dep_004A31FC(Dir);
  dep_004A35D4(Dir, 1 / Len);
  dep_004A2A60(F4C.dep_00890D28, Dir, Ax);
  if dep_004A3264(Ax) < 0.001 * 0.001 then
    Ax := dep_008FC834^
  else
    dep_004A328C(Ax);
  A := dep_004A67B8(dep_004A29D0(F4C.dep_00890D28, Dir));
  A := dep_004A6E64(A, 0.025, 3.1165926456451416);
  Dir := F4C.dep_00890D28;
  dep_004A3A84(Dir, Ax, -A);
  dep_004A3A84(Dir, F4C.dep_00890D28, -dep_004A64E4(Dt));
  R := dep_004A368C(Dir, Len);
  F44.dep_00890D00(R);
  if F2F0 <> 0 then
    F2F4 := F44.dep_00890D28;
  dep_007AB6BC;
end;
end.
