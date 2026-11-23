unit GB008C8CD4;
interface
type
TV008C8CD4 = class;
TW008C8CD4 = class;
TV008C8CD4 = class(TObject)  function dep_008C70D8: TW008C8CD4; procedure sub_008C8CD4; end;
TW008C8CD4 = class(TObject) Pad0: array[0..3] of Byte; FX: TW008C8CD4; procedure dep_008AB888; end;
implementation
function TV008C8CD4.dep_008C70D8: TW008C8CD4;
begin Result := nil; end;
procedure TW008C8CD4.dep_008AB888;
begin end;
procedure TV008C8CD4.sub_008C8CD4;
begin if dep_008C70D8 <> nil then dep_008C70D8.FX.dep_008AB888; end;
end.
