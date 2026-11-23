unit GB0080C9D8;
interface
type
TV0080C9D8 = class;
TW0080C9D8 = class;
TV0080C9D8 = class(TObject) Pad0: array[0..3] of Byte; FX: TW0080C9D8; procedure sub_0080C9D8(Value: TW0080C9D8); end;
TW0080C9D8 = class(TObject) Pad0: array[0..31] of Byte; FO: TObject;  end;
implementation
procedure TV0080C9D8.sub_0080C9D8(Value: TW0080C9D8);
begin FX := Value; FX.FO := Self; end;
end.
