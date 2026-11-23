unit GB008650D0;
interface
type
TV008650D0 = class;
TW008650D0 = class;
TV008650D0 = class(TObject) Pad0: array[0..39] of Byte; FX: TW008650D0; function sub_008650D0: Pointer; end;
TW008650D0 = class(TObject) Pad0: array[0..3] of Byte; FY: Pointer;  end;
implementation
function TV008650D0.sub_008650D0: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
