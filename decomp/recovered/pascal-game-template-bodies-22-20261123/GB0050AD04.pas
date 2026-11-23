unit GB0050AD04;
interface
type
TW0050AD04_0 = class;
TV0050AD04 = class;
TW0050AD04_0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: TV0050AD04;
  procedure dep_00890844(P0: TObject);
  procedure dep_0042E490(P0: TObject);
end;
TV0050AD04 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0050AD04_0;
  procedure dep_0050AC78;
  procedure sub_0050AD04(A: TW0050AD04_0);
end;
implementation
procedure TW0050AD04_0.dep_00890844(P0: TObject);
begin end;
procedure TW0050AD04_0.dep_0042E490(P0: TObject);
begin end;
procedure TV0050AD04.dep_0050AC78;
begin end;
procedure TV0050AD04.sub_0050AD04(A: TW0050AD04_0);
begin
  if F34 = A then Exit;
  if F34 <> nil then begin
F34.dep_00890844(Self);
F34.F68 := nil;
end;
  F34 := A;
  if F34 <> nil then begin
F34.dep_0042E490(Self);
F34.F68 := Self;
end;
  dep_0050AC78;
end;
end.
