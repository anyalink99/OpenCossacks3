unit GB004F074C;
interface
type
TV004F074C = class;
TW004F074C_1 = class;
TW004F074C_2 = class;
TV004F074C = class(TObject) Pad0: array[0..19] of Byte; F18: TW004F074C_1; Pad1: array[0..99] of Byte; F80: TW004F074C_2; procedure dep_004F09A8; procedure sub_004F074C; end;
TW004F074C_1 = class(TObject)  procedure dep_004EF41C; end;
TW004F074C_2 = class(TObject)  procedure dep_004EED6C; end;
implementation
procedure TV004F074C.dep_004F09A8;
begin end;
procedure TW004F074C_1.dep_004EF41C;
begin end;
procedure TW004F074C_2.dep_004EED6C;
begin end;
procedure TV004F074C.sub_004F074C;
begin dep_004F09A8; F18.dep_004EF41C; F80.dep_004EED6C; end;
end.
