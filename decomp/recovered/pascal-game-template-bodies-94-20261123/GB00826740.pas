unit GB00826740;
interface
type
TRA = record A, B: Integer; end;
TOb = class(TObject)
  procedure dep_004CBD38(const A: TRA);
end;
TQ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TOb;
end;
TArr = array[0..0] of TQ;
TL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: ^TArr;
  FC: Integer;
end;
TK = class(TObject)
  F4: TL;
end;
TX = class(TObject)
  procedure sub_00826740(const A: TRA; B: TK);
end;
implementation
procedure TOb.dep_004CBD38(const A: TRA); begin end;
procedure TX.sub_00826740(const A: TRA; B: TK);
var I: Integer;
begin
  for I := B.F4.FC - 1 downto 0 do
    B.F4.F8^[I].FC.dep_004CBD38(A);
end;
end.
