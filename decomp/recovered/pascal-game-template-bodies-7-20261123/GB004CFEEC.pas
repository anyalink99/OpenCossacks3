unit GB004CFEEC;
interface
type
TV004CFEEC = class;
TV004CFEEC = class(TObject) Pad0: array[0..47] of Byte; FX: Pointer; function sub_004CFEEC: Boolean; end;
implementation
function TV004CFEEC.sub_004CFEEC: Boolean;
begin Result := FX <> nil; end;
end.
