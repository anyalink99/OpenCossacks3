unit GB0056AA68I0;
interface
type
TW0056AA68_0 = class;
TV0056AA68 = class;
TW0056AA68_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV0056AA68 = class(TObject)
  F4: TW0056AA68_0;
  procedure dep_0056A9B4(P0: Integer);
  procedure sub_0056AA68;
end;
implementation
procedure TV0056AA68.dep_0056A9B4(P0: Integer);
begin end;
procedure TV0056AA68.sub_0056AA68;
var I1: Integer;
begin
  for I1 := 0 to ((F4.FC) - 1) do begin
dep_0056A9B4(I1);
end;
end;
end.
