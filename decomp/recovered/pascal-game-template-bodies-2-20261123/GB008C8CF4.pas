unit GB008C8CF4;
interface
type
TV008C8CF4 = class;
TW008C8CF4 = class;
TV008C8CF4 = class(TObject)  function dep_008C70D8: TW008C8CF4; procedure sub_008C8CF4; end;
TW008C8CF4 = class(TObject) Pad0: array[0..3] of Byte; FX: TW008C8CF4; procedure dep_008AFBF0; end;
implementation
function TV008C8CF4.dep_008C70D8: TW008C8CF4;
begin Result := nil; end;
procedure TW008C8CF4.dep_008AFBF0;
begin end;
procedure TV008C8CF4.sub_008C8CF4;
begin if dep_008C70D8 <> nil then dep_008C70D8.FX.dep_008AFBF0; end;
end.
