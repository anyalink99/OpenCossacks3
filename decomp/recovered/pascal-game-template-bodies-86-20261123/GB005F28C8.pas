//005F28C8 63 GB005F28C8.TX.sub_005F28C8 @TX.sub_005F28C8
unit GB005F28C8;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TR = record A: array[0..15] of Byte; end;
TM = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TR;
  procedure dep_00890CD0(const V: TVec4);
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TM;
  procedure sub_005F28C8(const P: TVec4; D: Double);
end;
function dep_004A2888(const R: TR; const P: TVec4; A, B: Single): TVec4;
implementation
procedure TM.dep_00890CD0(const V: TVec4); begin end;
function dep_004A2888(const R: TR; const P: TVec4; A, B: Single): TVec4; begin end;
procedure TX.sub_005F28C8(const P: TVec4; D: Double);
begin
  F10.dep_00890CD0(dep_004A2888(F10.F1C, P, 1.0, D));
end;
end.
