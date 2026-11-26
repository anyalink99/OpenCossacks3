unit GB007B63E4;
{$G+}
interface
uses GC007B63E4;
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TVec3;
  procedure dep_007B3C28;
  function dep_007B59C0(const A, B: TVec3; P: Pointer; S: Single): Boolean;
  function sub_007B63E4(O: TX; P: Pointer; S: Single): Boolean;
end;
var dep_008FA5C4: Single;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A6A5C(V: Single): Integer;
procedure dep_004A2C00(const A, B: TVec3; var C: TVec3; T: Single);
function dep_004A2B6C(A, B, T: Single): Single;
implementation
procedure TX.dep_007B3C28; begin end;
function TX.dep_007B59C0(const A, B: TVec3; P: Pointer; S: Single): Boolean; begin Result := False; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
procedure dep_004A2C00(const A, B: TVec3; var C: TVec3; T: Single); begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TX.sub_007B63E4(O: TX; P: Pointer; S: Single): Boolean;
var
  HA: Single;
  HB: Single;
  T: Single;
  A: TVec3;
  B: TVec3;
  C: TVec3;
  I: Integer;
  N: Integer;
begin I := I;
  if O <> nil then begin
    Result := True;
    dep_007B3C28;
    O.dep_007B3C28;
    A := F48;
    B := O.F48;
    if (P <> nil) and not dep_007B59C0(A, B, P, 1) then
      Result := False
    else begin
      HA := dep_008FA508.F5C.dep_00739BF8.dep_0080FFE0(A.X, -A.Z);
      HB := dep_008FA508.F5C.dep_00739BF8.dep_0080FFE0(B.X, -B.Z);
      HA := HA + S;
      HB := HB + S;
      N := dep_004A6A5C(dep_005103E0(F48, O.F48) / dep_008FA5C4);
      if N = 0 then
        Result := True
      else
        for I := 0 to N do begin
          dep_004A2C00(A, B, C, I / N);
          T := dep_004A2B6C(HA, HB, I / N);
          C.Y := dep_008FA508.F5C.dep_00739BF8.dep_0081118C(C.X, -C.Z);
          if C.Y > T then begin
            Result := False;
            Exit;
          end;
        end;
    end;
  end else
    Result := False;
end;
end.
