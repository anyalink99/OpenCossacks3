unit GB0072D314;
interface
type
TX = class(TObject)
  function dep_0072D2B8: Single;
  function sub_0072D314(I: Integer): Integer;
end;
function dep_004A698C(V: Single): Integer;
implementation
function TX.dep_0072D2B8: Single; begin Result := 0; end;
function dep_004A698C(V: Single): Integer; begin Result := 0; end;
function TX.sub_0072D314(I: Integer): Integer;
begin
  Result := dep_004A698C(dep_0072D2B8 * I);
end;
end.
