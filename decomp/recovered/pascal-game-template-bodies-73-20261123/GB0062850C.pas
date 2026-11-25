unit GB0062850C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TC0080973C = class(TObject)
  procedure dep_0080B208(const V: TVec3);
  procedure dep_0080B234(S: Single);
  procedure dep_0080B24C(S: Single);
  procedure dep_0080A294(S: Single);
end;
TT = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Double;
end;
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: TVec3;
  F1C, F20, F24, F28: Single;
  F2C: TVec3;
  F38, F3C, F40, F44: Single;
  F48: TVec3;
  F54, F58, F5C, F60, F64: Single;
  F68: Boolean;
  function dep_004CC5C8: TObject;
  procedure sub_0062850C(T: TT);
end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
procedure TC0080973C.dep_0080B208(const V: TVec3); begin end;
procedure TC0080973C.dep_0080B234(S: Single); begin end;
procedure TC0080973C.dep_0080B24C(S: Single); begin end;
procedure TC0080973C.dep_0080A294(S: Single); begin end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
procedure TX.sub_0062850C(T: TT);
var O: TC0080973C; V: TVec3;
begin
  if dep_004CC5C8 is TC0080973C then begin
    O := TC0080973C(dep_004CC5C8);
    if FC + F28 + F44 > 0 then begin
      if F60 = 0 then F60 := T.F8;
      F64 := T.F8;
      if (FC > 0) and (F64 - F60 < FC) then begin
        V := dep_004A2C00(F10, F2C, (F64 - F60) / FC);
        O.dep_0080B208(V);
        O.dep_0080B234(dep_004A2B6C(F1C, F38, (F64 - F60) / FC));
        O.dep_0080B24C(dep_004A2B6C(F20, F3C, (F64 - F60) / FC));
        O.dep_0080A294(dep_004A2B6C(F24, F40, (F64 - F60) / FC));
      end else if (F44 > 0) and (F64 - F60 > FC + F28) then begin
        V := dep_004A2C00(F2C, F48, (F64 - (F60 + FC + F28)) / F44);
        O.dep_0080B208(V);
        O.dep_0080B234(dep_004A2B6C(F38, F54, (F64 - (F60 + FC + F28)) / F44));
        O.dep_0080B24C(dep_004A2B6C(F3C, F58, (F64 - (F60 + FC + F28)) / F44));
        O.dep_0080A294(dep_004A2B6C(F40, F5C, (F64 - (F60 + FC + F28)) / F44));
      end else begin
        O.dep_0080B208(F2C);
        O.dep_0080B234(F38);
        O.dep_0080B24C(F3C);
        O.dep_0080A294(F40);
      end;
      if F60 + FC + F28 + F44 <= F64 then
        if F68 then F60 := T.F8
        else begin
          FC := 0;
          F28 := 0;
          F44 := 0;
        end;
    end;
  end;
end;
end.
