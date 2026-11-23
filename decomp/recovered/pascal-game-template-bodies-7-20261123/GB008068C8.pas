unit GB008068C8;
interface
type
TV008068C8 = class;
TV008068C8 = class(TObject) Pad0: array[0..39] of Byte; FB: Single; FA: Single; function sub_008068C8(V: Boolean): Single; end;
implementation
function TV008068C8.sub_008068C8(V: Boolean): Single;
begin if not V then Result := FA else Result := FB; end;
end.
