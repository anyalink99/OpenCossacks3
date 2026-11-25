unit GB00597308;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
var dep_008FC308: PVec3;
function dep_005970C4(A: TObject; var V1, V2: TVec3; Y: Single): Boolean;
procedure dep_004A22F4(X, Y, Z: Single; var R: TVec3);
function sub_00597308(A, B: TObject; var P: TVec3; Y: Single; var Q: TVec3): Single;
implementation
function dep_005970C4(A: TObject; var V1, V2: TVec3; Y: Single): Boolean; begin Result := False; end;
procedure dep_004A22F4(X, Y, Z: Single; var R: TVec3); begin end;
function sub_00597308(A, B: TObject; var P: TVec3; Y: Single; var Q: TVec3): Single;
var F1: Boolean; X1, X2: Single; V1, V2, V3, V4: TVec3; F2: Boolean;
begin
  Result := 0;
  P := dep_008FC308^;
  Q := dep_008FC308^;
  if (A <> nil) and (B <> nil) then begin
    F1 := dep_005970C4(A, V1, V2, Y);
    F2 := dep_005970C4(B, V3, V4, Y);
    {$B+}
    if F1 and F2 then begin
    {$B-}
      X1 := (V2.Z - V1.Z) * (Y - V1.X) / (V2.X - V1.X) + V1.Z;
      X2 := (V4.Z - V3.Z) * (Y - V3.X) / (V4.X - V3.X) + V3.Z;
      dep_004A22F4(Y, 0, X1, P);
      dep_004A22F4(Y, 0, X2, Q);
      Result := X1 - X2;
    end else if F1 and not F2 then begin
      X1 := (V2.Z - V1.Z) * (Y - V1.X) / (V2.X - V1.X) + V1.Z;
      X2 := V3.Z;
      dep_004A22F4(Y, 0, X1, P);
      dep_004A22F4(Y, 0, X2, Q);
      Result := X1 - X2;
    {$B+}
    end else if not F1 and F2 then begin
    {$B-}
      X1 := V1.Z;
      X2 := (V4.Z - V3.Z) * (Y - V3.X) / (V4.X - V3.X) + V3.Z;
      dep_004A22F4(Y, 0, X1, P);
      dep_004A22F4(Y, 0, X2, Q);
      Result := X1 - X2;
    end else if not F1 and not F2 then begin
      X1 := V1.Z;
      X2 := V3.Z;
      dep_004A22F4(Y, 0, X1, P);
      dep_004A22F4(Y, 0, X2, Q);
      Result := X1 - X2;
    end;
  end;
end;
end.
