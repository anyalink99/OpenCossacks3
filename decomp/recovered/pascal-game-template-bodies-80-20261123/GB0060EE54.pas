//60EE54 155 sub_0060EE54 sub_0060EE54
unit GB0060EE54;
interface
var dep_009044D0: array[0..255] of WideString;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_0040C950(V, D: Integer): AnsiString;
procedure sub_0060EE54(R1, R2, R3: Integer; N: Integer; var S: AnsiString);
implementation
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_0040C950(V, D: Integer): AnsiString; begin end;
procedure sub_0060EE54(R1, R2, R3: Integer; N: Integer; var S: AnsiString);
var I: Integer;
begin
  N := dep_004A6E54(N, 0, 255);
  S := '';
  for I := 1 to Length(dep_009044D0[N]) do
    S := S + dep_0040C950(Ord(dep_009044D0[N][I]), 4);
end;
end.
