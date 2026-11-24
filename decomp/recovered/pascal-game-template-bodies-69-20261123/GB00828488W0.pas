unit GB00828488W0;
interface
type
TW00828488_0 = class;
TV00828488 = class;
TW00828488_2 = class;
TW00828488_0 = class(TObject)
  Pad0: array[0..367] of Byte;
  F174: Integer;
end;
TV00828488 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW00828488_2;
  procedure dep_0082243C(P0: TObject; P1: Byte);
  procedure dep_004CBC20(P0: TObject; P1: Byte);
  procedure sub_00828488(A: TW00828488_0; B: Byte);
end;
TW00828488_2 = class(TObject)
  procedure dep_0089E030(P0: Integer; P1: Integer);
end;
TC007C3160 = class(TW00828488_0) end;
implementation
procedure TV00828488.dep_0082243C(P0: TObject; P1: Byte);
begin end;
procedure TV00828488.dep_004CBC20(P0: TObject; P1: Byte);
begin end;
procedure TW00828488_2.dep_0089E030(P0: Integer; P1: Integer);
begin end;
procedure TV00828488.sub_00828488(A: TW00828488_0; B: Byte);
begin
  if ((A is TC007C3160)) and (A.F174 > 0) then begin
with TW00828488_0(A) do begin
Self.F190.dep_0089E030(F174, 0);
F174 := 0;
end;
end;
  dep_0082243C(A, B);
  dep_004CBC20(A, B);
end;
end.
