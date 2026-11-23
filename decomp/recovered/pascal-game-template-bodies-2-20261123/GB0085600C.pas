unit GB0085600C;
interface
type
TV0085600C = class;
TV0085600C = class(TObject) Pad0: array[0..79] of Byte; FB: Boolean; function dep_00855FE8: Boolean; function sub_0085600C: Boolean; end;
implementation
function TV0085600C.dep_00855FE8: Boolean;
begin Result := False; end;
function TV0085600C.sub_0085600C: Boolean;
begin Result := dep_00855FE8 and FB; end;
end.
