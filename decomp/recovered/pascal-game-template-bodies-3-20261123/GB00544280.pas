unit GB00544280;
interface
type
TV00544280 = class;
TV00544280 = class(TObject) Pad0: array[0..32] of Byte; FA: Byte; Pad1: array[0..1] of Byte; FB: Integer; function sub_00544280: Integer; end;
implementation
function TV00544280.sub_00544280: Integer;
begin Result := FA * FB; end;
end.
