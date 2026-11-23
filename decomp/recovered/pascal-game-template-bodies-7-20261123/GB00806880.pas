unit GB00806880;
interface
type
TV00806880 = class;
TV00806880 = class(TObject) Pad0: array[0..31] of Byte; FA: Single; FB: Single; function sub_00806880(V: Boolean): Single; end;
implementation
function TV00806880.sub_00806880(V: Boolean): Single;
begin if not V then Result := FA else Result := FB; end;
end.
