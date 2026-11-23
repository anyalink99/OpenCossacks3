unit GB004E6494;
interface
type
TW004E6494_0 = class;
TV004E6494 = class;
TW004E6494_0 = class(TObject)
  function dep_0040D1F8: AnsiString;
end;
TV004E6494 = class(TObject)
  function dep_004E6450(const P0: AnsiString): Integer;
  function sub_004E6494(A: TW004E6494_0; B: Integer): Integer;
end;
procedure dep_00405960(var P0; P1: Integer; P2: Integer);
implementation
function TW004E6494_0.dep_0040D1F8: AnsiString;
begin Result := ''; end;
function TV004E6494.dep_004E6450(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure dep_00405960(var P0; P1: Integer; P2: Integer);
begin end;
function TV004E6494.sub_004E6494(A: TW004E6494_0; B: Integer): Integer;
var L4: AnsiString; L0: Integer;
begin
  L4 := A.dep_0040D1F8;
  dep_00405960(L4, 1, 1);
  L0 := dep_004E6450(L4);
  Result := L0;
end;
end.
