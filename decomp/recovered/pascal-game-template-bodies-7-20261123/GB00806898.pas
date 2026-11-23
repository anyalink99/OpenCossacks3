unit GB00806898;
interface
type
TV00806898 = class;
TV00806898 = class(TObject) Pad0: array[0..31] of Byte; FB: Single; FA: Single; function sub_00806898(V: Boolean): Single; end;
implementation
function TV00806898.sub_00806898(V: Boolean): Single;
begin if not V then Result := FA else Result := FB; end;
end.
