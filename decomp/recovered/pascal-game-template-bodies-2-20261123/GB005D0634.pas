unit GB005D0634;
interface
type
TV005D0634 = class;
TV005D0634 = class(TObject) Pad0: array[0..67] of Byte; FB: Boolean; function dep_005D0610: Boolean; function sub_005D0634: Boolean; end;
implementation
function TV005D0634.dep_005D0610: Boolean;
begin Result := False; end;
function TV005D0634.sub_005D0634: Boolean;
begin Result := dep_005D0610 and FB; end;
end.
