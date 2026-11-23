unit GB00544274;
interface
type
TV00544274 = class;
TV00544274 = class(TObject) Pad0: array[0..31] of Byte; FA: Byte; Pad1: array[0..2] of Byte; FB: Integer; function sub_00544274: Integer; end;
implementation
function TV00544274.sub_00544274: Integer;
begin Result := FA * FB; end;
end.
