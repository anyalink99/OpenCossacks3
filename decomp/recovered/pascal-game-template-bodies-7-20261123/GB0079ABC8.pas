unit GB0079ABC8;
interface
type
TV0079ABC8 = class;
TW0079ABC8 = class;
TV0079ABC8 = class(TObject) Pad0: array[0..51] of Byte; FX: TW0079ABC8; FV: Integer; procedure sub_0079ABC8(Value: Integer); end;
TW0079ABC8 = class(TObject) Pad0: array[0..95] of Byte; FY: Integer;  end;
implementation
procedure TV0079ABC8.sub_0079ABC8(Value: Integer);
begin FV := Value; FX.FY := FV; end;
end.
