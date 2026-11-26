unit GB006ECB74;
interface
function dep_004B004C: Integer;
function dep_004B016C: Integer;
function dep_004B0234: Integer;
procedure sub_006ECB74(var A, B, C: Integer); stdcall;
implementation
function dep_004B004C: Integer; begin Result := 0; end;
function dep_004B016C: Integer; begin Result := 0; end;
function dep_004B0234: Integer; begin Result := 0; end;
procedure sub_006ECB74(var A, B, C: Integer); stdcall;
begin
  A := dep_004B004C and $7F;
  B := dep_004B016C;
  C := dep_004B0234;
end;
end.
