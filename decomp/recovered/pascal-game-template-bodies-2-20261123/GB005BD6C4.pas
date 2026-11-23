unit GB005BD6C4;
interface
type
TV005BD6C4 = class;
TV005BD6C4 = class(TObject) Pad0: array[0..71] of Byte; FB: Boolean; function dep_005BD6A0: Boolean; function sub_005BD6C4: Boolean; end;
implementation
function TV005BD6C4.dep_005BD6A0: Boolean;
begin Result := False; end;
function TV005BD6C4.sub_005BD6C4: Boolean;
begin Result := dep_005BD6A0 and FB; end;
end.
