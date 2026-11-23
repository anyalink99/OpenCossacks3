unit GB0082AF0C;
interface
type
TV0082AF0C = class;
TW0082AF0C_1 = class;
TV0082AF0C = class(TObject)
  Pad0: array[0..295] of Byte;
  F12C: Single;
  procedure sub_0082AF0C(A: TW0082AF0C_1);
end;
TW0082AF0C_1 = class(TObject)
  procedure dep_004A225C(P0: Single; P1: Single; P2: Single; P3: Single);
end;
implementation
procedure TW0082AF0C_1.dep_004A225C(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0082AF0C.sub_0082AF0C(A: TW0082AF0C_1);
begin
  A.dep_004A225C(0.0, 1.0, 0.0, (-F12C));
end;
end.
