unit GB00734594;
interface
type
TVec3 = record X, Y, Z: Single; end;
TW3 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  Pad1: array[0..$A3-$50-1] of Byte;
  FA3: Byte;
  FA4: Byte;
  Pad2: array[0..$BD-$A5-1] of Byte;
  FBD: Byte;
  procedure dep_007BFED8(const A, B: TVec3);
  procedure dep_007BDF18(S: Single);
  procedure dep_007B5430(B: Byte);
  procedure dep_007B7264;
end;
TW1 = class(TObject)
  function dep_005B4170: Integer;
  function dep_005B4134(X, Y: Single): TVec3;
  function dep_005B4110(X, Y: Single): Single;
  function dep_005B412C: TVec3;
  function dep_005B4148: Single;
  procedure dep_005B3E6C;
  function dep_005B40E4: Byte;
  procedure dep_005B3E78;
end;
TV00734594 = class(TObject)
  Pad0: array[0..$13C-5] of Byte;
  F13C: Integer;
  F140: Single;
  F144: Single;
  procedure dep_00734250(A: TW1; var P: TW3; var Q: TW3);
  function sub_00734594(A: TW1): Boolean;
end;
implementation
procedure TW3.dep_007BFED8(const A, B: TVec3); begin end;
procedure TW3.dep_007BDF18(S: Single); begin end;
procedure TW3.dep_007B5430(B: Byte); begin end;
procedure TW3.dep_007B7264; begin end;
function TW1.dep_005B4170: Integer; begin Result := 0; end;
function TW1.dep_005B4134(X, Y: Single): TVec3; begin Result.X := 0; end;
function TW1.dep_005B4110(X, Y: Single): Single; begin Result := 0; end;
function TW1.dep_005B412C: TVec3; begin Result.X := 0; end;
function TW1.dep_005B4148: Single; begin Result := 0; end;
procedure TW1.dep_005B3E6C; begin end;
function TW1.dep_005B40E4: Byte; begin Result := 0; end;
procedure TW1.dep_005B3E78; begin end;
procedure TV00734594.dep_00734250(A: TW1; var P: TW3; var Q: TW3); begin end;
function TV00734594.sub_00734594(A: TW1): Boolean;
var P, Q: TW3; V1, V2: TVec3;
begin
  Result := False;
  dep_00734250(A, P, Q);
  if P <> nil then begin
    Q.F4C := A.dep_005B4170;
    if F13C > 0 then begin
      V1 := A.dep_005B4134(F140, F144);
      V2 := A.dep_005B4134(F140, F144);
      P.dep_007BFED8(V1, V2);
      P.dep_007BDF18(A.dep_005B4110(F140, F144));
    end else begin
      V1 := A.dep_005B412C;
      V2 := A.dep_005B412C;
      P.dep_007BFED8(V1, V2);
      P.dep_007BDF18(A.dep_005B4148);
    end;
    A.dep_005B3E6C;
    P.dep_007B5430(A.dep_005B40E4);
    P.FBD := A.dep_005B40E4;
    P.FA3 := A.dep_005B40E4;
    P.FA4 := A.dep_005B40E4;
    A.dep_005B3E78;
    P.dep_007B7264;
    Result := True;
  end;
end;
end.
