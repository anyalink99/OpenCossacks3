unit GB0081C5D8;
interface
type
TX = class(TObject)
  function sub_0081C5D8(P: Integer): Integer;
end;
function dep_004A698C(A, B: Single): Integer;
function dep_004A648C(I: Integer): Single;
function dep_004A6A5C(S: Single): Integer;
implementation
function dep_004A698C(A, B: Single): Integer; begin Result := 0; end;
function dep_004A648C(I: Integer): Single; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function TX.sub_0081C5D8(P: Integer): Integer;
begin
  Result := dep_004A6A5C(dep_004A648C(dep_004A698C(2, Ln(P) / Ln(2))));
end;
end.
