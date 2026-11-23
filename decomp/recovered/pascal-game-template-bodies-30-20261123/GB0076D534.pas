unit GB0076D534;
{$G+}
interface
uses GC0076D534;
type
TV0076D534 = class;
TW0076D534_1 = class;
TV0076D534 = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: TW0076D534_1;
  Pad1: array[0..103] of Byte;
  F32C: Integer;
  procedure dep_0076C95C;
  procedure sub_0076D534;
end;
TW0076D534_1 = class(TObject)
  procedure dep_00863A38(P0: Integer);
end;
implementation
procedure TV0076D534.dep_0076C95C;
begin end;
procedure TW0076D534_1.dep_00863A38(P0: Integer);
begin end;
procedure TV0076D534.sub_0076D534;
begin
  if F32C = 0 then Exit;
  if F2C0 = nil then Exit;
  dep_009048F0 := 1;
  F2C0.dep_00863A38(F32C);
  dep_0076C95C;
end;
end.
