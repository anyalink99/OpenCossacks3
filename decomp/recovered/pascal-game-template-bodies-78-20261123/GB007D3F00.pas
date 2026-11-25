unit GB007D3F00;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TN = class(TObject)
  function dep_00890D28: TVec3;
end;
T8 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TN;
  function dep_007CC928(A, B, C, D: Single): Byte;
  function dep_007CC45C: TVec3;
end;
TEC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..18] of Byte;
  F20: TVec3;
  Pad1: array[0..15] of Byte;
  F3C: Single;
  Pad2: array[0..3] of Byte;
  F44: Integer;
  Pad3: array[0..163] of Byte;
  FEC: TEC;
  Pad4: array[0..3] of Byte;
  FF4: Single;
  Pad5: array[0..5] of Byte;
  FFE: Byte;
  Pad6: array[0..36] of Byte;
  F124: Single;
  procedure dep_007D2998;
  procedure dep_007D3D98;
  function dep_007D1CF8: Boolean;
  function dep_007D1E2C: Integer;
  procedure sub_007D3F00;
end;
var dep_008FC428: ^Single; dep_008FCB48: ^Single; dep_008FC308: PVec3;
function dep_004A2520(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_0050FD4C(const A: TVec3; var B: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A6E64(A, B, C: Single): Single;
function dep_004A67B8(V: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
implementation
function TN.dep_00890D28: TVec3; begin end;
function T8.dep_007CC928(A, B, C, D: Single): Byte; begin Result := 0; end;
function T8.dep_007CC45C: TVec3; begin end;
procedure TX.dep_007D2998; begin end;
procedure TX.dep_007D3D98; begin end;
function TX.dep_007D1CF8: Boolean; begin Result := False; end;
function TX.dep_007D1E2C: Integer; begin Result := 0; end;
function dep_004A2520(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_0050FD4C(const A: TVec3; var B: TVec3): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A67B8(V: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_007D3F00;
var R: Single; V, U: TVec3;
begin
  dep_007D2998;
  if FF4 <= F3C then begin
    dep_007D3D98;
    if not dep_007D1CF8 then Exit;
    dep_007D2998;
  end;
  if (FFE = 0) and (FEC.F14 > dep_008FC428^) and (dep_007D1E2C = F44) and (FF4 < FEC.F10) then
    case F8.dep_007CC928(F20.X, F20.Y, F20.Z, 90) of
      1: FFE := 1;
      2: FFE := 3;
      3: FFE := 2;
    else
      FFE := 4;
    end;
  if (FFE = 0) and (FEC.FC > dep_008FC428^) then begin
    V := dep_004A2520(F20, F8.F44.dep_00890D28);
    V.Y := 0;
    U := F8.dep_007CC45C;
    U.Y := 0;
    dep_004A328C(U);
    if dep_0050FD4C(V, dep_008FC308^) then V := U;
    R := dep_004A6E64(dep_004A3528(V, U), -1, 1);
    if dep_004A67B8(R) > FEC.FC * dep_008FCB48^ then begin
      F124 := R;
      if dep_004A2A60(V, U).Y > 0 then FFE := 6 else FFE := 7;
    end;
  end;
  if FFE = 0 then FFE := 5;
end;
end.
