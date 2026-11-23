unit GB00883DC8;
interface
type
TW00883DC8_0 = class;
TV00883DC8 = class;
TW00883DC8_0 = class(TObject) Pad0: array[0..11] of Byte; F10: Integer; procedure dep_00884BD0(P0: TObject); end;
TV00883DC8 = class(TObject)  procedure dep_00883DE4(P0: Integer); procedure sub_00883DC8(A: TW00883DC8_0); end;
implementation
procedure TW00883DC8_0.dep_00884BD0(P0: TObject);
begin end;
procedure TV00883DC8.dep_00883DE4(P0: Integer);
begin end;
procedure TV00883DC8.sub_00883DC8(A: TW00883DC8_0);
begin A.dep_00884BD0(Self); dep_00883DE4(A.F10); end;
end.
