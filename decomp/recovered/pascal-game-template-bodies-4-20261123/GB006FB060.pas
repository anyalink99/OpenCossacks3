unit GB006FB060;
interface
type
TW006FB060 = class(TObject) Pad0: array[0..699] of Byte; FB: Byte;  end;
procedure sub_006FB060(V: Byte); stdcall;
function dep_00703BFC: TW006FB060;
implementation
function dep_00703BFC: TW006FB060;
begin Result := nil; end;
procedure sub_006FB060(V: Byte); stdcall;
begin if dep_00703BFC <> nil then dep_00703BFC.FB := V; end;
end.
