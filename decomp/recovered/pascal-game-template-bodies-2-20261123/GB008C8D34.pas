unit GB008C8D34;
interface
type
TV008C8D34 = class;
TW008C8D34 = class;
TV008C8D34 = class(TObject)  function dep_008C70D8: TW008C8D34; procedure sub_008C8D34; end;
TW008C8D34 = class(TObject) Pad0: array[0..3] of Byte; FX: TW008C8D34; procedure dep_008B0158; end;
implementation
function TV008C8D34.dep_008C70D8: TW008C8D34;
begin Result := nil; end;
procedure TW008C8D34.dep_008B0158;
begin end;
procedure TV008C8D34.sub_008C8D34;
begin if dep_008C70D8 <> nil then dep_008C70D8.FX.dep_008B0158; end;
end.
