unit GB004F24F4;
interface
type TD004EB9C0 = class(TObject) constructor dep_004EB9C0(P0: TObject); end; TD004EB9C0C = class of TD004EB9C0;
type
TV004F24F4 = class;
TP004F24F4 = class(TObject) constructor Create; end;
TV004F24F4 = class(TP004F24F4)
  Pad0: array[0..7] of Byte;
  FC: TD004EB9C0;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  constructor Create;
end;
var dep_004E7E5C: TD004EB9C0C;
implementation
constructor TD004EB9C0.dep_004EB9C0(P0: TObject);
begin end;
constructor TP004F24F4.Create;
begin end;
constructor TV004F24F4.Create;
begin
  inherited Create;
  F14 := 0;
  FC := dep_004E7E5C.dep_004EB9C0(Self);
end;
end.
