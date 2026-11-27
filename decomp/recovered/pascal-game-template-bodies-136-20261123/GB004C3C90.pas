unit GB004C3C90;
interface
type
TC004229D8 = class(TObject)
  procedure dep_00427C4C(B: Boolean);
  procedure dep_00427B9C(B: Boolean);
  procedure dep_00426354;
  procedure dep_00426410;
end;
TX = class(TObject)
  Pad: array[4..$3B] of Byte;
  F3C: string;
  procedure dep_004C39CC(L: TC004229D8);
  procedure sub_004C3C90(const S: string; B: Boolean);
end;
implementation
procedure TC004229D8.dep_00427C4C(B: Boolean); begin end;
procedure TC004229D8.dep_00427B9C(B: Boolean); begin end;
procedure TC004229D8.dep_00426354; begin end;
procedure TC004229D8.dep_00426410; begin end;
procedure TX.dep_004C39CC(L: TC004229D8); begin end;
procedure TX.sub_004C3C90(const S: string; B: Boolean);
var L: TC004229D8;
  procedure dep_004C3A4C(const P: string; Q: TC004229D8);
  begin
    if B then Q.dep_00426354;
  end;
begin
  F3C := S;
  L := TC004229D8.Create;
  L.dep_00427C4C(False);
  L.dep_00427B9C(True);
  L.dep_00426354;
  dep_004C3A4C(S, L);
  L.dep_00426410;
  dep_004C39CC(L);
  L.Free;
end;
end.
