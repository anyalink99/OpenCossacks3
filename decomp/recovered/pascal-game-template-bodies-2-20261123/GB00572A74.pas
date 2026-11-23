unit GB00572A74;
interface
type
TV00572A74 = class;
TW00572A74 = class;
TV00572A74 = class(TObject) Pad0: array[0..27] of Byte; FX: TW00572A74; procedure sub_00572A74; end;
TW00572A74 = class(TObject) Pad0: array[0..11] of Byte; FO: Pointer; procedure dep_00863EB8; procedure dep_00863A5C; end;
implementation
procedure TW00572A74.dep_00863EB8;
begin end;
procedure TW00572A74.dep_00863A5C;
begin end;
procedure TV00572A74.sub_00572A74;
begin FX.dep_00863EB8; FX.FO := nil; FX.dep_00863A5C; end;
end.
