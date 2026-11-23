unit GB00614730;
interface
type
TV00614730 = class;
TW00614730 = class;
TV00614730 = class(TObject) Pad0: array[0..15] of Byte; FA: TW00614730; FB: TW00614730; procedure sub_00614730(B: Pointer); end;
TW00614730 = class(TObject)  procedure dep_0061445C(B: Pointer); end;
implementation
procedure TW00614730.dep_0061445C(B: Pointer);
begin end;
procedure TV00614730.sub_00614730(B: Pointer);
begin FA.dep_0061445C(B); FB.dep_0061445C(B); end;
end.
