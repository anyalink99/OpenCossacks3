unit GB0078E470;
interface
type
TV0078E470 = class;
TW0078E470 = class;
TV0078E470 = class(TObject) Pad0: array[0..31] of Byte; FX: TW0078E470; procedure sub_0078E470; end;
TW0078E470 = class(TObject) Pad0: array[0..11] of Byte; FO: TObject; procedure dep_00863EB8; end;
implementation
procedure TW0078E470.dep_00863EB8;
begin end;
procedure TV0078E470.sub_0078E470;
begin FX.dep_00863EB8; FX.FO := Self; end;
end.
