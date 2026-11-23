unit GB00614750;
interface
type
TV00614750 = class;
TW00614750 = class;
TV00614750 = class(TObject) Pad0: array[0..15] of Byte; FA: TW00614750; FB: TW00614750; procedure sub_00614750(B: Pointer); end;
TW00614750 = class(TObject)  procedure dep_00614498(B: Pointer); end;
implementation
procedure TW00614750.dep_00614498(B: Pointer);
begin end;
procedure TV00614750.sub_00614750(B: Pointer);
begin FA.dep_00614498(B); FB.dep_00614498(B); end;
end.
