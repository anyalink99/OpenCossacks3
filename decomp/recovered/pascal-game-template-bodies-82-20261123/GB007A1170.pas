unit GB007A1170;
interface
type
TVec3 = record X, Y, Z: Single; end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
end;
TOb = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TA;
  Pad1: array[0..$64-$18-1] of Byte;
  F64: TVec3;
  F70: TVec3;
  Pad2: array[0..$8C-$7C-1] of Byte;
  F8C: Single;
end;
TX = class(TObject)
  procedure sub_007A1170(O: TOb; var R: TVec3);
end;
procedure dep_004A368C(const V: TVec3; S: Single; var R: TVec3);
procedure dep_004A2504(const A, B: TVec3; var R: TVec3);
implementation
procedure dep_004A368C(const V: TVec3; S: Single; var R: TVec3); begin end;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3); begin end;
procedure TX.sub_007A1170(O: TOb; var R: TVec3);
var H: Single; T: TVec3;
begin
  H := O.F14.F18 * O.F8C / 2;
  dep_004A368C(O.F70, H, T);
  dep_004A2504(O.F64, T, R);
end;
end.
