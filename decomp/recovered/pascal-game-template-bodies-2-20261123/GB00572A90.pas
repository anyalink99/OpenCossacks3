unit GB00572A90;
interface
type
TV00572A90 = class;
TW00572A90 = class;
TV00572A90 = class(TObject) Pad0: array[0..31] of Byte; FX: TW00572A90; procedure sub_00572A90; end;
TW00572A90 = class(TObject) Pad0: array[0..11] of Byte; FO: Pointer; procedure dep_00863EB8; procedure dep_00863A5C; end;
implementation
procedure TW00572A90.dep_00863EB8;
begin end;
procedure TW00572A90.dep_00863A5C;
begin end;
procedure TV00572A90.sub_00572A90;
begin FX.dep_00863EB8; FX.FO := nil; FX.dep_00863A5C; end;
end.
