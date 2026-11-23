unit GB0053C0B0;
interface
type
TW0053C0B0_0 = class;
TV0053C0B0 = class;
TW0053C0B0_2 = class;
TW0053C0B0_0 = class(TObject)

end;
TV0053C0B0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  procedure sub_0053C0B0(A: TW0053C0B0_2);
end;
TW0053C0B0_2 = class(TObject)
  procedure dep_004A21E8(P0: Single; P1: Single; P2: Single; P3: Single);
end;
var dep_0090302C: TW0053C0B0_0;
procedure dep_004AA264(P0: TObject; P1: TObject);
implementation
procedure TW0053C0B0_2.dep_004A21E8(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure dep_004AA264(P0: TObject; P1: TObject);
begin end;
procedure TV0053C0B0.sub_0053C0B0(A: TW0053C0B0_2);
begin
  dep_004AA264(dep_0090302C, Self);
  A.dep_004A21E8(1.0, 1.0, 1.0, FC);
end;
end.
