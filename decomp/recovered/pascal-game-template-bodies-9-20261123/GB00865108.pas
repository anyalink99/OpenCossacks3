unit GB00865108;
interface
type
TW00865108 = class(TObject) procedure dep_004A96C4; end;
TV00865108 = class(TObject) Pad0: array[0..39] of Byte; FX: TW00865108; procedure sub_00865108; end;
implementation
procedure TW00865108.dep_004A96C4;
begin end;
procedure TV00865108.sub_00865108;
begin if FX <> nil then FX.dep_004A96C4; end;
end.
