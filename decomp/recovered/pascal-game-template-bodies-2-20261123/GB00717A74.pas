unit GB00717A74;
interface
type
TV00717A74 = class;
TW00717A74 = class;
TV00717A74 = class(TObject) Pad0: array[0..91] of Byte; FX: TW00717A74; procedure sub_00717A74(B: Pointer); end;
TW00717A74 = class(TObject)  procedure dep_0078FAB8(B: Pointer); end;
implementation
procedure TW00717A74.dep_0078FAB8(B: Pointer);
begin end;
procedure TV00717A74.sub_00717A74(B: Pointer);
begin if FX <> nil then FX.dep_0078FAB8(B); end;
end.
