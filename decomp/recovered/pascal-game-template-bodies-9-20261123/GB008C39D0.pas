unit GB008C39D0;
interface
type
TD008C39D0 = class(TObject) constructor dep_008C5618(AOwner: TObject); end;
TD008C39D0C = class of TD008C39D0;
var dep_008C255C: TD008C39D0C;
var dep_009059BC: TD008C39D0;
function sub_008C39D0: TD008C39D0;
implementation
constructor TD008C39D0.dep_008C5618(AOwner: TObject);
begin end;
function sub_008C39D0: TD008C39D0;
begin if dep_009059BC = nil then dep_009059BC := dep_008C255C.dep_008C5618(nil); Result := dep_009059BC; end;
end.
