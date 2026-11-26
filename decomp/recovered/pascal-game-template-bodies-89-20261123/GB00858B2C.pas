unit GB00858B2C;
interface
type
TM = array[0..15] of Single;
TX = class(TObject)
  F4: Integer;
  F8: TM;
  procedure sub_00858B2C(P: TX);
end;
implementation
procedure TX.sub_00858B2C(P: TX);
begin
  F4 := P.F4;
  F8 := P.F8;
end;
end.
