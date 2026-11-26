unit GB0073EDBC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TM = record A: array[0..15] of Single; end;
TF = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec3;
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TF;
  procedure dep_004CB614(const M: TM; const V: TVec4);
end;
TL = class(TObject)
  function dep_0075E0F4: Integer;
  function dep_0075DF14(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TM;
  Pad1: array[0..$164-$E8-1] of Byte;
  F164: TL;
  procedure sub_0073EDBC;
end;
procedure dep_004A229C(var D: TVec4; const S: TVec3);
implementation
procedure TC007C3160.dep_004CB614(const M: TM; const V: TVec4); begin end;
function TL.dep_0075E0F4: Integer; begin Result := 0; end;
function TL.dep_0075DF14(I: Integer): TObject; begin Result := nil; end;
procedure dep_004A229C(var D: TVec4; const S: TVec3); begin end;
procedure TX.sub_0073EDBC;
var V: TVec4; I: Integer;
begin
  for I := 0 to F164.dep_0075E0F4 - 1 do
    if F164.dep_0075DF14(I) is TC007C3160 then begin
      dep_004A229C(V, TC007C3160(F164.dep_0075DF14(I)).F48.F1C);
      TC007C3160(F164.dep_0075DF14(I)).dep_004CB614(FA8, V);
    end;
end;
end.
