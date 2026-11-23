unit GB00770E8C;
interface
type
TV00770E8C = class;
TW00770E8C = class;
TV00770E8C = class(TObject) Pad0: array[0..911] of Byte; FL: TW00770E8C; procedure sub_00770E8C(P: Pointer); end;
TW00770E8C = class(TObject)  function dep_0089DF38(P: Pointer): Integer; function dep_0089DD90(P: Pointer): Integer; end;
implementation
function TW00770E8C.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
function TW00770E8C.dep_0089DD90(P: Pointer): Integer;
begin Result := 0; end;
procedure TV00770E8C.sub_00770E8C(P: Pointer);
begin if FL.dep_0089DF38(P) = -1 then FL.dep_0089DD90(P); end;
end.
