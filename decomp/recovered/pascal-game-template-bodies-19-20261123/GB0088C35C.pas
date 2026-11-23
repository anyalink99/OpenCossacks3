unit GB0088C35C;
interface
type TD00890888 = class(TObject) constructor dep_00890888(P0: TObject; P1: Integer; P2: Integer); end; TD00890888C = class of TD00890888;
type
TV0088C35C = class;
TP0088C35C = class(TObject) constructor Create; end;
TV0088C35C = class(TP0088C35C)
  Pad0: array[0..99] of Byte;
  F68: TD00890888;
  F6C: Integer;
  constructor Create;
end;
var dep_008FBD00: Integer;
var dep_00890314: TD00890888C;
implementation
constructor TD00890888.dep_00890888(P0: TObject; P1: Integer; P2: Integer);
begin end;
constructor TP0088C35C.Create;
begin end;
constructor TV0088C35C.Create;
begin
  inherited Create;
  F68 := dep_00890314.dep_00890888(Self, dep_008FBD00, 1);
  F6C := 1065353216;
end;
end.
