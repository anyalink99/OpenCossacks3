unit GB00861DAC;
interface
type TD008618E8 = class(TObject) constructor dep_008618E8(P0: Integer); end; TD008618E8C = class of TD008618E8;
type
TV00861DAC = class;
TP00861DAC = class(TObject) constructor Create; end;
TV00861DAC = class(TP00861DAC)
  Pad0: array[0..7] of Byte;
  FC: TD008618E8;
  constructor Create;
end;
var dep_008615C0: TD008618E8C;
implementation
constructor TD008618E8.dep_008618E8(P0: Integer);
begin end;
constructor TP00861DAC.Create;
begin end;
constructor TV00861DAC.Create;
begin
  inherited Create;
  FC := dep_008615C0.dep_008618E8(0);
end;
end.
