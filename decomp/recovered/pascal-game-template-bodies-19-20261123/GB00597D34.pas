unit GB00597D34;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV00597D34 = class;
TP00597D34 = class(TObject) constructor Create; end;
TV00597D34 = class(TP00597D34)
  F4: AnsiString;
  F8: Integer;
  FC: TD00404544;
  Pad0: array[0..19] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  Pad1: array[0..7] of Byte;
  F3C: Integer;
  procedure dep_00597FA4(P0: Byte);
  constructor Create(A: Integer);
end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TV00597D34.dep_00597FA4(P0: Byte);
begin end;
constructor TP00597D34.Create;
begin end;
constructor TV00597D34.Create(A: Integer);
begin
  F8 := A;
  FC := dep_00422354.dep_00404544;
  F28 := 1065353216;
  F24 := 100;
  F30 := 1065353216;
  F2C := 100;
  F3C := 1050253722;
  inherited Create;
  dep_00597FA4(1);
  F4 := 'defname';
end;
end.
