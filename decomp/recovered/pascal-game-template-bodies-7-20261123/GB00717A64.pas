unit GB00717A64;
interface
type
TV00717A64 = class;
TV00717A64 = class(TObject) Pad0: array[0..459] of Byte; FClipCursor: Boolean; procedure dep_007179A4(Value: Boolean); procedure sub_00717A64(Value: Boolean); end;
implementation
procedure TV00717A64.dep_007179A4(Value: Boolean);
begin end;
procedure TV00717A64.sub_00717A64(Value: Boolean);
begin FClipCursor := Value; dep_007179A4(FClipCursor); end;
end.
