unit GB0073EF78;
interface
type
TR = record A, B, C, D, E: Integer; end;
TX = class(TObject)
  Pad0: array[0..$13C-5] of Byte;
  F13C: Integer;
  F140: Integer;
  F144: Integer;
  F148: Byte;
  F14C: Integer;
  F150: TR;
  procedure dep_0073DBDC(K: Byte);
  procedure sub_0073EF78(const R: TR; B: Byte; P1, P2, P3, P4: Integer);
end;
implementation
procedure TX.dep_0073DBDC(K: Byte); begin end;
procedure TX.sub_0073EF78(const R: TR; B: Byte; P1, P2, P3, P4: Integer);
begin
  dep_0073DBDC(16);
  F13C := P1;
  F140 := P2;
  F144 := P3;
  F148 := B;
  F14C := P4;
  F150 := R;
end;
end.
