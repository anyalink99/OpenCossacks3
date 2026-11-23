unit GB004F0E78;
interface
type
TW004F0E78 = class(TObject) procedure dep_004F0BF8; end;
TV004F0E78 = class(TObject) Pad0: array[0..47] of Byte; FX: TW004F0E78; procedure sub_004F0E78; end;
implementation
procedure TW004F0E78.dep_004F0BF8;
begin end;
procedure TV004F0E78.sub_004F0E78;
begin if FX <> nil then FX.dep_004F0BF8; end;
end.
