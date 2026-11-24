unit GB00619728W0;
interface
type
TW00619728_0 = class;
TV00619728 = class;
TW00619728_2 = class;
TW00619728_3 = class;
TW00619728_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
end;
TV00619728 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00619728_2;
  F10: TW00619728_3;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_00619728(A: TW00619728_0);
end;
TW00619728_2 = class(TObject)
  procedure dep_006146F8(P0: Integer);
end;
TW00619728_3 = class(TObject)
  procedure dep_006146F8(P0: Integer);
end;
TC006122E8 = class(TW00619728_0) end;
implementation
procedure TV00619728.dep_004C43E0(P0: TObject);
begin end;
procedure TW00619728_2.dep_006146F8(P0: Integer);
begin end;
procedure TW00619728_3.dep_006146F8(P0: Integer);
begin end;
procedure TV00619728.sub_00619728(A: TW00619728_0);
begin
  if (A is TC006122E8) then begin
with TW00619728_0(A) do begin
Self.FC.dep_006146F8(FC);
Self.F10.dep_006146F8(F10);
end;
end;
  dep_004C43E0(A);
end;
end.
