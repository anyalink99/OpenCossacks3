unit GB00593760;
interface
uses GC00593760;
type
TV3 = record X, Y, Z: Single; end;
TP00593760 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV00593760 = class(TP00593760)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Boolean;
  F38: Single;
  Pad1: array[0..3] of Byte;
  F40: Boolean;
  F44: array[0..255] of TV3;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TP00593760.Create(AOwner: TObject); begin end;
constructor TV00593760.Create(AOwner: TObject);
var
  Z, R, A: Single;
  I: Integer;
begin
  inherited Create(AOwner);
  F2C := 128;
  F30 := 128;
  F34 := False;
  F38 := 0.99;
  F40 := False;
  Randomize;
  dep_008F2008 := Random(10000);
  for I := 0 to 255 do
  begin
    Z := 1 - Random * 2;
    R := Sqrt(1 - Z * Z);
    A := Random * (2 * Pi);
    F44[I].X := Cos(A) * R;
    F44[I].Y := Sin(A) * R;
    F44[I].Z := Z;
  end;
end;
end.
