unit GB004D1898;
interface
type
TX = class(TObject)
  Pad0: array[0..$140-5] of Byte;
  F140: Integer; F144: Single; F148: Int64; F150: Single;
  procedure sub_004D1898(P: Integer);
end;
var dep_00902E8C: Integer; dep_00902E90: Integer;
var Freq: Int64 absolute dep_00902E8C;
procedure dep_00891630(var C: Int64);
implementation
procedure dep_00891630(var C: Int64); begin end;
procedure TX.sub_004D1898(P: Integer);
var T1, T0: Int64;
begin
  dep_00891630(T0);
  if F140 = 0 then dep_00891630(F148);
  Inc(F140, P);
  dep_00891630(T1);
  F150 := (T1 - T0) / Freq;
  Dec(T1, F148);
  if T1 > 0 then F144 := (F140 * Freq) / T1;
end;
initialization
  dep_00902E90 := 0;
end.
