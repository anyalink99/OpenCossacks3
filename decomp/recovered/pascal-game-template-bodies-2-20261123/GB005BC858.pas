unit GB005BC858;
interface
type
TV005BC858 = class;
TV005BC858 = class(TObject) Pad0: array[0..71] of Byte; FB: Boolean; function dep_005BC834: Boolean; function sub_005BC858: Boolean; end;
implementation
function TV005BC858.dep_005BC834: Boolean;
begin Result := False; end;
function TV005BC858.sub_005BC858: Boolean;
begin Result := dep_005BC834 and FB; end;
end.
