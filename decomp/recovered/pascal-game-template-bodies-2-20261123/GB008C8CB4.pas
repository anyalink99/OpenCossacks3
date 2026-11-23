unit GB008C8CB4;
interface
type
TV008C8CB4 = class;
TW008C8CB4 = class;
TV008C8CB4 = class(TObject)  function dep_008C70D8: TW008C8CB4; procedure sub_008C8CB4; end;
TW008C8CB4 = class(TObject) Pad0: array[0..3] of Byte; FX: TW008C8CB4; procedure dep_008AB958; end;
implementation
function TV008C8CB4.dep_008C70D8: TW008C8CB4;
begin Result := nil; end;
procedure TW008C8CB4.dep_008AB958;
begin end;
procedure TV008C8CB4.sub_008C8CB4;
begin if dep_008C70D8 <> nil then dep_008C70D8.FX.dep_008AB958; end;
end.
