unit GB005F3D20;
interface
type
TB = class(TObject)
  procedure dep_004AA1CC(A: Single; B: Single; C: Single; D: Single);
end;
TX = class(TObject)
  Pad0: array[0..$1B0-5] of Byte;
  F1B0: TB;
  procedure sub_005F3D20(X: Integer; Y: Integer; Z: Integer);
end;
implementation
procedure TB.dep_004AA1CC(A: Single; B: Single; C: Single; D: Single); begin end;
procedure TX.sub_005F3D20(X: Integer; Y: Integer; Z: Integer);
begin
  F1B0.dep_004AA1CC(X, Y, Z, 1);
end;
end.
