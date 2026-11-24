unit GB0052F388;
interface
type TD005172C4 = class(TObject) constructor dep_005172C4; end; TD005172C4C = class of TD005172C4;
type
TV0052F388 = class;
TV0052F388 = class(TObject)
  F4: Integer;
  F8: TD005172C4;
  FC: Integer;
  F10: Integer;
  constructor Create(A: Integer; S0: Integer);
end;
var dep_00517114: TD005172C4C;
implementation
constructor TD005172C4.dep_005172C4;
begin end;
constructor TV0052F388.Create(A: Integer; S0: Integer);
begin
  F4 := A;
  FC := S0;
  F8 := dep_00517114.dep_005172C4;
  F10 := -1;
end;
end.
