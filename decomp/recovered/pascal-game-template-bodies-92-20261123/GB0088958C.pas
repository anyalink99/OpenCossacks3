// symbol=GB0088958C.sub_0088958C keep=@Outer
unit GB0088958C;
interface
function dep_004A698C(V: Single): Integer;
procedure Outer;
implementation
function dep_004A698C(V: Single): Integer; begin Result := 0; end;
procedure Outer;
var A, B, C: Single; D: Integer;
  procedure sub_0088958C;
  begin
    D := dep_004A698C((A - B) * C);
  end;
begin
  sub_0088958C;
end;
end.
