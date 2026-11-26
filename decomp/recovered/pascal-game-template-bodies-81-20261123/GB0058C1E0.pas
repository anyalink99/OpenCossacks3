unit GB0058C1E0;
//sym TX.Create
{$G+}
interface
uses GC0058C1E0;
type
TF = class(TObject)
  procedure dep_004E9A58(const V: TR16);
end;
TD004E9988 = class(TF) constructor dep_004E9988(A: TObject); end;
TD004E9988C = class of TD004E9988;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TF;
  F10: TF;
  F14: Integer;
  F18: Integer;
  constructor Create;
end;
var dep_004E6CA4: TD004E9988C;
implementation
procedure TF.dep_004E9A58(const V: TR16); begin end;
constructor TD004E9988.dep_004E9988(A: TObject); begin end;
constructor TX.Create;
begin
  FC := dep_004E6CA4.dep_004E9988(nil);
  FC.dep_004E9A58(dep_008F598C);
  F10 := dep_004E6CA4.dep_004E9988(nil);
  F10.dep_004E9A58(dep_008F598C);
  F14 := 16;
  F18 := 4;
end;
end.
