unit GB00806818;
interface
type
TV00806818 = class;
TV00806818 = class(TObject) Pad0: array[0..15] of Byte; FA: Single; FB: Single; function sub_00806818(V: Boolean): Single; end;
implementation
function TV00806818.sub_00806818(V: Boolean): Single;
begin if not V then Result := FA else Result := FB; end;
end.
