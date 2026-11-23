unit GB008068B0;
interface
type
TV008068B0 = class;
TV008068B0 = class(TObject) Pad0: array[0..39] of Byte; FA: Single; FB: Single; function sub_008068B0(V: Boolean): Single; end;
implementation
function TV008068B0.sub_008068B0(V: Boolean): Single;
begin if not V then Result := FA else Result := FB; end;
end.
