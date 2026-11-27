unit GB0083A244;
//va=83A244
//size=88
//sym=TX.Create
//keep=@TX.Create
//binds={"GB0083A244.TP.Create": 8623112}
interface
type
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure dep_00427C4C(B: Boolean);
end;
TD00404544C = class of TD00404544;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$14-5] of Byte;
  F14: TD00404544;
  constructor Create(A: TObject);
end;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.dep_00427C4C(B: Boolean); begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(A: TObject);
begin
  inherited Create(A);
  F14 := dep_004229D8.dep_00404544;
  F14.dep_00427C4C(False);
end;
end.
