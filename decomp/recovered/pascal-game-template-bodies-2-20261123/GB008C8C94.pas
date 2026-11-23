unit GB008C8C94;
interface
type
TV008C8C94 = class;
TW008C8C94 = class;
TV008C8C94 = class(TObject)  function dep_008C70D8: TW008C8C94; procedure sub_008C8C94; end;
TW008C8C94 = class(TObject) Pad0: array[0..3] of Byte; FX: TW008C8C94; procedure dep_008B37D0; end;
implementation
function TV008C8C94.dep_008C70D8: TW008C8C94;
begin Result := nil; end;
procedure TW008C8C94.dep_008B37D0;
begin end;
procedure TV008C8C94.sub_008C8C94;
begin if dep_008C70D8 <> nil then dep_008C70D8.FX.dep_008B37D0; end;
end.
