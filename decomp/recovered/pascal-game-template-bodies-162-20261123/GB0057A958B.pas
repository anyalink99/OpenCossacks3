unit GB0057A958B;
interface
var
  dep_008F7020: Integer;
function dep_004087E4(A: Integer; B: Integer): Integer; stdcall;
procedure sub_0057A958;
implementation
function dep_004087E4(A: Integer; B: Integer): Integer; stdcall; begin Result := 0; end;
procedure sub_0057A958;
var Z: Integer;
begin
  Z := 0;
  dep_004087E4(Z, 4);
  dep_008F7020 := 0;
end;
end.
