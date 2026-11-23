unit GB0078F880;
interface
type
TV0078F880 = class;
TV0078F880 = class(TObject) Pad0: array[0..47] of Byte; FX: Pointer; procedure dep_0078FFB0; procedure sub_0078F880(P: Pointer); end;
implementation
procedure TV0078F880.dep_0078FFB0;
begin end;
procedure TV0078F880.sub_0078F880(P: Pointer);
begin if P <> FX then begin dep_0078FFB0; FX := P; end; end;
end.
