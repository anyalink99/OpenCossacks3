unit GB0076B8B8;
interface
type
TV0076B8B8 = class;
TW0076B8B8 = class;
TV0076B8B8 = class(TObject) Pad0: array[0..931] of Byte; FX: TW0076B8B8; procedure sub_0076B8B8(B: Pointer); end;
TW0076B8B8 = class(TObject)  procedure dep_0042E0D4(B: Pointer); end;
implementation
procedure TW0076B8B8.dep_0042E0D4(B: Pointer);
begin end;
procedure TV0076B8B8.sub_0076B8B8(B: Pointer);
begin if FX <> nil then FX.dep_0042E0D4(B); end;
end.
