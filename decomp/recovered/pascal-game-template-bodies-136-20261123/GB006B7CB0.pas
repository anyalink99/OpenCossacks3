unit GB006B7CB0;
interface
type
TX3DArray = array of array of array of Integer;
TXQuadTree = record A, B: Integer; C: TX3DArray; end;
TO4 = class(TObject)
  function dep_007D9C20(A, B: Integer): TXQuadTree;
end;
T5C = class(TObject)
  F4: TO4;
end;
T4C = class(TObject)
  Pad0: array[0..$5C-4-1] of Byte;
  F5C: T5C;
end;
TG = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: T4C;
end;
function dep_00705944: TG;
function dep_008472FC(const S: AnsiString): Integer;
procedure sub_006B7CB0(S: AnsiString; A: Integer); pascal;
implementation
function TO4.dep_007D9C20(A, B: Integer): TXQuadTree; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_008472FC(const S: AnsiString): Integer; begin Result := 0; end;
procedure sub_006B7CB0(S: AnsiString; A: Integer); pascal;
var N: Integer;
begin
  if dep_00705944.F4C.F5C.F4 <> nil then
  begin
    N := dep_008472FC(S);
    dep_00705944.F4C.F5C.F4.dep_007D9C20(A, N);
  end;
end;
end.
