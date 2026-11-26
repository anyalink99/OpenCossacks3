unit GB004CA490;
interface
type
TV = record X, Y, Z, W: Single; end;
PV = ^TV;
TO2 = class(TObject)
  Pad0: array[0..$C-1] of Byte;
  F10: TV;
  F20: TV;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TO2;
  procedure dep_004CA154;
  procedure sub_004CA490(const P: TV);
end;
procedure dep_004A227C(const A, B: TV; S: Single);
implementation
procedure TX.dep_004CA154; begin end;
procedure dep_004A227C(const A, B: TV; S: Single); begin end;
procedure TX.sub_004CA490(const P: TV);
begin
  dep_004CA154;
  dep_004A227C(P, PV(Integer(F30) + $10)^, 0);
end;
end.
