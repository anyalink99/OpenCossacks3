//5F9B94 76 @Outer
unit GB005F9B94;
interface
type
TMsgR = packed record
  A: array[0..6] of Integer;
end;
procedure Outer;
implementation
function dep_00408EF4(A, B, C, D: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408E84(var M: TMsgR): LongBool; stdcall; begin Result := False; end;
function dep_004088CC(var M: TMsgR): Integer; stdcall; begin Result := 0; end;
function dep_00408C9C(var M: TMsgR; H, F1, F2, R: Cardinal): LongBool; stdcall; begin Result := False; end;
procedure Outer;
var F: Boolean;
  procedure sub_005F9B94(A, B, C: Integer);
  var M: TMsgR;
  begin
    dep_00408EF4(A, B, C, 0);
    if F then
      while dep_00408C9C(M, 0, $100, $108, 1) do
      begin
        dep_00408E84(M);
        dep_004088CC(M);
      end;
  end;
begin
  F := False;
  sub_005F9B94(0, 0, 0);
end;
end.
