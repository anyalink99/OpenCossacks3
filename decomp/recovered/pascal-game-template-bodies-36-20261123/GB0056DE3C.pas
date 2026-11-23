unit GB0056DE3C;
{$G+}
interface
uses GC0056DE3C;
type
TW0056DE3C_0 = class;
TV0056DE3C = class;
TW0056DE3C_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TV0056DE3C = class(TObject)
  procedure dep_00515C98(P0: TObject);
  procedure sub_0056DE3C(A: TW0056DE3C_0);
end;
implementation
procedure TV0056DE3C.dep_00515C98(P0: TObject);
begin end;
procedure TV0056DE3C.sub_0056DE3C(A: TW0056DE3C_0);
begin
  if A.F1C = 0 then Exit;
  dep_009031B4(A.F1C);
  dep_00515C98(A);
end;
end.
