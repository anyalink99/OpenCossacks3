unit GB008C0D48;
interface
type
TD008C0D48 = class(TObject) constructor dep_00474E04(AOwner: TObject); end;
TD008C0D48C = class of TD008C0D48;
var dep_008C0B30: TD008C0D48C;
var dep_009059A0: TD008C0D48;
function sub_008C0D48: TD008C0D48;
implementation
constructor TD008C0D48.dep_00474E04(AOwner: TObject);
begin end;
function sub_008C0D48: TD008C0D48;
begin if dep_009059A0 = nil then dep_009059A0 := dep_008C0B30.dep_00474E04(nil); Result := dep_009059A0; end;
end.
