unit GB00834F70;
interface
type
TW00834F70_0 = class;
TV00834F70 = class;
TW00834F70_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TV00834F70 = class(TObject)
  function dep_00425C6C: Integer;
  function sub_00834F70(A: AnsiString; B: Integer): Integer;
end;
var dep_008331FC: TClass;
function dep_00404730(P0: Integer; P1: TClass): TW00834F70_0;
implementation
function TV00834F70.dep_00425C6C: Integer;
begin Result := 0; end;
function dep_00404730(P0: Integer; P1: TClass): TW00834F70_0;
begin Result := nil; end;
function TV00834F70.sub_00834F70(A: AnsiString; B: Integer): Integer;
var L0: TW00834F70_0;
begin
  L0 := dep_00404730(dep_00425C6C, dep_008331FC);
  L0.F10 := A;
  Result := Integer(L0);
end;
end.
