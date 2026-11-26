unit GB008929BC;
//keep ["TC004229D8"]
interface
type
TC004229D8 = class(TObject)
end;
TOSWModLib = class(TObject)
  F4: Integer;
  F8: Int64;
  F10: Integer;
  F14: Integer;
  F18: TC004229D8;
  F1C: Pointer;
  procedure dep_00892914(const S: AnsiString);
  procedure dep_00892E98;
  constructor Create(P: Pointer; S: AnsiString);
end;
implementation
procedure TOSWModLib.dep_00892914(const S: AnsiString); begin end;
procedure TOSWModLib.dep_00892E98; begin end;
constructor TOSWModLib.Create(P: Pointer; S: AnsiString);
begin
  F8 := 0;
  F10 := 0;
  F1C := P;
  F18 := TC004229D8.Create;
  dep_00892914(S);
  dep_00892E98;
end;
end.
