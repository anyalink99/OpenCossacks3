unit GB00770FD4;
interface
type
TV00770FD4 = class;
TW00770FD4 = class;
TV00770FD4 = class(TObject) Pad0: array[0..911] of Byte; FL: TW00770FD4; function sub_00770FD4(P: Pointer): Boolean; end;
TW00770FD4 = class(TObject)  function dep_0089DF38(P: Pointer): Integer; end;
implementation
function TW00770FD4.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
function TV00770FD4.sub_00770FD4(P: Pointer): Boolean;
begin Result := FL.dep_0089DF38(P) >= 0; end;
end.
