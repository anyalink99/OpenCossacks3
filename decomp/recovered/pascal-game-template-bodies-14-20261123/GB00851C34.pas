unit GB00851C34;
interface
type
TW00851C34_0 = class;
TV00851C34 = class;
TW00851C34_0 = class(TObject)  function dep_00853558(P0: Integer): Integer; end;
TV00851C34 = class(TObject) Pad0: array[0..3] of Byte; F8: TW00851C34_0; procedure dep_00851BDC(P0: Integer); procedure sub_00851C34(A: Integer); end;
implementation
function TW00851C34_0.dep_00853558(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00851C34.dep_00851BDC(P0: Integer);
begin end;
procedure TV00851C34.sub_00851C34(A: Integer);
begin dep_00851BDC(F8.dep_00853558(A)); end;
end.
