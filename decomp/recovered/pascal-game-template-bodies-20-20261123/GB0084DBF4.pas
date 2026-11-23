unit GB0084DBF4;
interface
type
TV0084DBF4 = class;
TW0084DBF4_1 = class;
TV0084DBF4 = class(TObject)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: TW0084DBF4_1;
  procedure sub_0084DBF4(A: Integer);
end;
TW0084DBF4_1 = class(TObject)
  F4: Integer;
end;
implementation
procedure TV0084DBF4.sub_0084DBF4(A: Integer);
var T0: TW0084DBF4_1;
begin
  F4 := A;
  T0 := FC;
  if Pointer(T0) = nil then Exit;
  T0.F4 := F4;
end;
end.
