unit GB00851C5C;
interface
type
TW00851C5C_0 = class;
TV00851C5C = class;
TW00851C5C_0 = class(TObject)  function dep_00853530(P0: Integer): Integer; end;
TV00851C5C = class(TObject) Pad0: array[0..3] of Byte; F8: TW00851C5C_0; procedure dep_00851BDC(P0: Integer); procedure sub_00851C5C(A: Integer); end;
implementation
function TW00851C5C_0.dep_00853530(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00851C5C.dep_00851BDC(P0: Integer);
begin end;
procedure TV00851C5C.sub_00851C5C(A: Integer);
begin dep_00851BDC(F8.dep_00853530(A)); end;
end.
