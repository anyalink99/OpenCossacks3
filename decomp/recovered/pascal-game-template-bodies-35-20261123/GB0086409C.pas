unit GB0086409C;
interface
type
TV0086409C = class;
TW0086409C_1 = class;
TV0086409C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0086409C_1;
  function sub_0086409C(A: Integer; B: Integer): Integer;
end;
TW0086409C_1 = class(TObject)
  function dep_008653E4(P0: Integer): AnsiString;
end;
function dep_0040C9B4(const P0: AnsiString; P1: Integer): Integer;
implementation
function TW0086409C_1.dep_008653E4(P0: Integer): AnsiString;
begin Result := ''; end;
function dep_0040C9B4(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
function TV0086409C.sub_0086409C(A: Integer; B: Integer): Integer;
var L0: Integer;
begin
  L0 := dep_0040C9B4(F18.dep_008653E4(A), 0);
  Result := L0;
end;
end.
