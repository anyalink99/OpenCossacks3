unit GB0059440C;
//keep ["TC0059356C", "TC005936F8"]
//sym GB0059440C
interface
type
TC0059356C = class(TObject) end;
TC005936F8 = class(TObject) end;
procedure dep_004E9868(C: TClass);
procedure dep_004E97E4(C, D: TClass);
procedure sub_0059440C;
implementation
procedure dep_004E9868(C: TClass); begin end;
procedure dep_004E97E4(C, D: TClass); begin end;
procedure sub_0059440C;
begin end;
initialization
  dep_004E9868(TC0059356C);
  dep_004E97E4(TC0059356C, TC005936F8);
end.
