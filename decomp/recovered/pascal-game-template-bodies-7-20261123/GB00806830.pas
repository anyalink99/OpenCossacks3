unit GB00806830;
interface
type
TV00806830 = class;
TV00806830 = class(TObject) Pad0: array[0..15] of Byte; FB: Single; FA: Single; function sub_00806830(V: Boolean): Single; end;
implementation
function TV00806830.sub_00806830(V: Boolean): Single;
begin if not V then Result := FA else Result := FB; end;
end.
