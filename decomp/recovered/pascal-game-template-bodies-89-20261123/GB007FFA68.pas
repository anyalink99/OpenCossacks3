unit GB007FFA68;
interface
type
TG = class(TObject)
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088F0F0(A: Byte);
end;
TX = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Byte;
  procedure sub_007FFA68(G: TG);
end;
implementation
procedure TG.dep_0088FB78(A, B: Byte); begin end;
procedure TG.dep_0088F0F0(A: Byte); begin end;
procedure TX.sub_007FFA68(G: TG);
begin
  case FB4 of
    0: G.dep_0088FB78(8, 5);
    1: G.dep_0088FB78(8, 7);
  end;
  G.dep_0088F0F0(0);
end;
end.
