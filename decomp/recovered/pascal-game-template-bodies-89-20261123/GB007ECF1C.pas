unit GB007ECF1C;
interface
type
TC007EBAE4 = class(TObject)
  procedure dep_007ED6C4;
end;
T4 = class(TObject)
  F4: TObject;
end;
TX = class(TObject)
  F4: T4;
  procedure sub_007ECF1C;
end;
//KEEPC ["TC007EBAE4"]
implementation
procedure TC007EBAE4.dep_007ED6C4; begin end;
procedure TX.sub_007ECF1C;
begin
  if (F4 <> nil) and (F4.F4 <> nil) and (F4.F4 is TC007EBAE4) then
    TC007EBAE4(F4.F4).dep_007ED6C4;
end;
end.
