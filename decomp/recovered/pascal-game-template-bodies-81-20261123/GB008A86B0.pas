unit GB008A86B0;
//SYM TX.Create
//KEEPC ["TC008A85F8"]
interface
type
TB = class(TObject) end;
TC008A85F8 = class(TB) constructor dep_008A8B48; end;
TX = class(TObject)
  F4: TB;
  F8: TB;
  FC: TB;
  F10: TB;
  F14: TB;
  F18: TB;
  constructor Create;
end;
implementation
constructor TC008A85F8.dep_008A8B48; begin end;
constructor TX.Create;
begin
  F8 := TC008A85F8.dep_008A8B48;
  FC := TC008A85F8.dep_008A8B48;
  F4 := TC008A85F8.dep_008A8B48;
  F10 := TC008A85F8.dep_008A8B48;
  F14 := TC008A85F8.dep_008A8B48;
  F18 := TC008A85F8.dep_008A8B48;
end;
end.
