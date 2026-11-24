unit GB00605958;
interface
type TD006058C8 = class(TObject) constructor dep_006058C8(P0: TObject); end; TD006058C8C = class of TD006058C8;
type
TV00605958 = class;
TP00605958 = class(TObject) constructor Create; end;
TV00605958 = class(TP00605958)
  Pad0: array[0..7] of Byte;
  FC: TD006058C8;
  F10: Boolean;
  Pad1: array[0..2] of Byte;
  F14: Integer;
  F18: Double;
  F20: Double;
  F28: Double;
  constructor Create;
end;
var dep_00604548: TD006058C8C;
implementation
constructor TD006058C8.dep_006058C8(P0: TObject);
begin end;
constructor TP00605958.Create;
begin end;
constructor TV00605958.Create;
begin
  inherited Create;
  FC := dep_00604548.dep_006058C8(Self);
  F10 := True;
  F14 := -1;
  F18 := 0;
  F20 := 0;
  F28 := 0;
end;
end.
