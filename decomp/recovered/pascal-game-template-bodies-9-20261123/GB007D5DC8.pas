unit GB007D5DC8;
interface
type
TW007D5DC8 = class(TObject) procedure dep_004A96C4; end;
TV007D5DC8 = class(TObject) Pad0: array[0..299] of Byte; FX: TW007D5DC8; procedure sub_007D5DC8; end;
implementation
procedure TW007D5DC8.dep_004A96C4;
begin end;
procedure TV007D5DC8.sub_007D5DC8;
begin if FX <> nil then FX.dep_004A96C4; end;
end.
