unit GB00730DC4;
interface
type
TV00730DC4 = class;
TV00730DC4 = class(TObject) Pad0: array[0..7] of Byte; FC: Integer; Pad1: array[0..11] of Byte; FS: Integer; function dep_00730DFC: Integer; procedure sub_00730DC4; end;
implementation
function TV00730DC4.dep_00730DFC: Integer;
begin Result := 0; end;
procedure TV00730DC4.sub_00730DC4;
var I: Integer;
begin I := dep_00730DFC; if (I >= 0) and (I < FC) then FS := I; end;
end.
