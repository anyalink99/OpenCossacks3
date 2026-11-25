unit GB0073EB8C;
interface
type
TVec3 = array[0..2] of Single;
TF4 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Pointer;
end;
TF164 = class(TObject)
  procedure V0; virtual;
  procedure V4(P: Pointer); virtual;
end;
TV0073EB8C = class(TObject)
  F4: TF4;
  Pad0: array[0..$6C-9] of Byte;
  F6C: Integer;
  F70: Integer;
  F74: TVec3;
  F80: Integer;
  F84: Integer;
  F88: Integer;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  F9C: Pointer;
  Pad1: array[0..$164-$A0-1] of Byte;
  F164: TF164;
  Pad2: array[0..$1E0-$168-1] of Byte;
  F1E0: Integer;
  F1E4: Single;
  procedure dep_0073E750;
  procedure sub_0073EB8C;
end;
function dep_00403A28(A, B: Single): Single;
function dep_004A2B6C(A: Single): Single;
function dep_0078FEC0(A, B: Pointer): Integer;
function dep_004A2338(const V1, V2: TVec3): TVec3;
function dep_0078EC3C(A: Pointer; B, C: Integer; const W: TVec3; P1, P2, P3, P4, P5, P6, P7: Integer): Pointer;
implementation
procedure TF164.V0; begin end;
procedure TF164.V4(P: Pointer); begin end;
procedure TV0073EB8C.dep_0073E750; begin end;
function dep_00403A28(A, B: Single): Single; begin Result := 0; end;
function dep_004A2B6C(A: Single): Single; begin Result := 0; end;
function dep_0078FEC0(A, B: Pointer): Integer; begin Result := 0; end;
function dep_004A2338(const V1, V2: TVec3): TVec3; begin end;
function dep_0078EC3C(A: Pointer; B, C: Integer; const W: TVec3; P1, P2, P3, P4, P5, P6, P7: Integer): Pointer; begin Result := nil; end;
procedure TV0073EB8C.sub_0073EB8C;
var V, W: TVec3; I: Integer;
begin
  if F9C <> nil then
    for I := 0 to F1E0 - 1 do
    begin
      if I = 0 then
      begin
        V[0] := 0;
        V[1] := 0;
        V[2] := 0;
      end
      else
      begin
        V[0] := dep_004A2B6C(dep_00403A28(-F1E4 / 2, F1E4 / 2));
        V[1] := 0;
        V[2] := dep_004A2B6C(dep_00403A28(-F1E4 / 2, F1E4 / 2));
      end;
      if dep_0078FEC0(F4.F60, F9C) >= 0 then
      begin
        W := dep_004A2338(F74, V);
        F164.V4(dep_0078EC3C(F9C, F70, F6C, W, F80, F84, F88, F8C, F90, F94, F98));
        dep_0073E750;
      end;
    end;
end;
end.
