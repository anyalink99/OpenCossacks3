unit GB008642F8;
interface
type
TV008642F8 = class;
TW008642F8_1 = class;
TV008642F8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW008642F8_1;
  function sub_008642F8(A: Integer; B: Integer): Integer;
end;
TW008642F8_1 = class(TObject)
  function dep_008653AC(P0: Integer): AnsiString;
end;
function dep_0040C9B4(const P0: AnsiString; P1: Integer): Integer;
implementation
function TW008642F8_1.dep_008653AC(P0: Integer): AnsiString;
begin Result := ''; end;
function dep_0040C9B4(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
function TV008642F8.sub_008642F8(A: Integer; B: Integer): Integer;
var L0: Integer;
begin
  L0 := dep_0040C9B4(F18.dep_008653AC(A), 0);
  Result := L0;
end;
end.
