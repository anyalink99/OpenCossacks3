unit GB007464A4;
// sym: TX.sub_007464A4
interface
type
TX = class(TObject)
  function dep_00745B10(B: Integer; C, D: Single): Integer;
  procedure dep_007456E4(var R: Integer; A: Pointer);
  function sub_007464A4(A: Pointer; B: Integer; C, D: Single): Integer;
end;
implementation
function TX.dep_00745B10(B: Integer; C, D: Single): Integer; begin Result := 0; end;
procedure TX.dep_007456E4(var R: Integer; A: Pointer); begin end;
function TX.sub_007464A4(A: Pointer; B: Integer; C, D: Single): Integer;
begin
  Result := dep_00745B10(B, C, D);
  if A <> nil then dep_007456E4(Result, A);
  B := B;
  B := B;
  A := A;
end;
end.
