unit GB007ED8A8;
interface
type
TD007ED8A8 = class(TObject) constructor dep_007ED1EC(A: Pointer); end;
TD007ED8A8C = class of TD007ED8A8;
var dep_007EBAE4: TD007ED8A8C;
function sub_007ED8A8(A: Pointer): TD007ED8A8;
implementation
constructor TD007ED8A8.dep_007ED1EC(A: Pointer);
begin end;
function sub_007ED8A8(A: Pointer): TD007ED8A8;
begin Result := dep_007EBAE4.dep_007ED1EC(A); end;
end.
