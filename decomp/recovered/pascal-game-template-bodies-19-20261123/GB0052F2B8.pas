unit GB0052F2B8;
interface
type TD005172C4 = class(TObject) constructor dep_005172C4; end; TD005172C4C = class of TD005172C4;
type
TV0052F2B8 = class;
TV0052F2B8 = class(TObject)
  F4: TD005172C4;
  F8: TD005172C4;
  FC: Integer;
  constructor Create(A: Integer);
end;
var dep_00517114: TD005172C4C;
implementation
constructor TD005172C4.dep_005172C4;
begin end;
constructor TV0052F2B8.Create(A: Integer);
begin
  F4 := dep_00517114.dep_005172C4;
  F8 := dep_00517114.dep_005172C4;
  FC := A;
end;
end.
