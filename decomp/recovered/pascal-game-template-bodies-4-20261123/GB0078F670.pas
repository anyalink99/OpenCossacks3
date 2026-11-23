unit GB0078F670;
interface
type
TV0078F670 = class;
TW0078F670 = class;
TV0078F670 = class(TObject) Pad0: array[0..31] of Byte; FX: TW0078F670; procedure dep_0078F68C; procedure sub_0078F670; end;
TW0078F670 = class(TObject) Pad0: array[0..11] of Byte; FO: TObject; procedure dep_00863984; end;
implementation
procedure TV0078F670.dep_0078F68C;
begin end;
procedure TW0078F670.dep_00863984;
begin end;
procedure TV0078F670.sub_0078F670;
begin FX.FO := Self; dep_0078F68C; FX.dep_00863984; end;
end.
