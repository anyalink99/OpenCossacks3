unit GB0057D9E8;
interface
type
TR = record A, B, C, D: Integer; end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: TR;
  procedure dep_0057DC54(A: Integer);
  procedure sub_0057D9E8(Src: TX);
end;
implementation
procedure TX.dep_0057DC54(A: Integer); begin end;
procedure TX.sub_0057D9E8(Src: TX);
begin
  if Src <> nil then begin
    dep_0057DC54(Src.F8);
    F20 := 0;
    FC := Src.FC;
    F10 := Src.F10;
    F18 := Src.F18;
    F14 := Src.F14;
    F1C := Src.F1C;
    F24 := Src.F24;
  end;
end;
end.
