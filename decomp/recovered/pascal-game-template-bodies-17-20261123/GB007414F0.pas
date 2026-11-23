unit GB007414F0;
interface
type
TV007414F0 = class;
TV007414F0 = class(TObject)
  Pad0: array[0..223] of Byte;
  FE4: Integer;
  procedure dep_00741538(P0: Byte);
  procedure sub_007414F0(A: Integer; B: Integer; S0: Integer);
end;
implementation
procedure TV007414F0.dep_00741538(P0: Byte);
begin end;
procedure TV007414F0.sub_007414F0(A: Integer; B: Integer; S0: Integer);
begin
  dep_00741538(5);
  FE4 := S0;
end;
end.
