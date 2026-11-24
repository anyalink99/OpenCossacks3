unit GB00565904;
interface
type
TV00565904 = class;
TW00565904_1 = class;
TW00565904_2 = class;
TV00565904 = class(TObject)
  function dep_0056554C: Integer;
  function dep_005658F4(P0: Integer): TW00565904_1;
  function sub_00565904(A: Integer): Integer;
end;
TW00565904_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00565904_2;
end;
TW00565904_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV00565904.dep_0056554C: Integer;
begin Result := 0; end;
function TV00565904.dep_005658F4(P0: Integer): TW00565904_1;
begin Result := nil; end;
function TW00565904_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV00565904.sub_00565904(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_0056554C;
  for I1 := 0 to (L0 - 1) do begin
if dep_005658F4(I1).F8.dep_0040BE30(A) then begin
Result := Integer(dep_005658F4(I1));
Break;
end;
end;
end;
end.
