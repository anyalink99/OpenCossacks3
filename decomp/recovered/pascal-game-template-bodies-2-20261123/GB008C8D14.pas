unit GB008C8D14;
interface
type
TV008C8D14 = class;
TW008C8D14 = class;
TV008C8D14 = class(TObject)  function dep_008C70D8: TW008C8D14; procedure sub_008C8D14; end;
TW008C8D14 = class(TObject) Pad0: array[0..3] of Byte; FX: TW008C8D14; procedure dep_008B7F58; end;
implementation
function TV008C8D14.dep_008C70D8: TW008C8D14;
begin Result := nil; end;
procedure TW008C8D14.dep_008B7F58;
begin end;
procedure TV008C8D14.sub_008C8D14;
begin if dep_008C70D8 <> nil then dep_008C70D8.FX.dep_008B7F58; end;
end.
