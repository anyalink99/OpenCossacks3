unit GB00610938;
//SYM sub_00610938
interface
procedure dep_00607B60(var A, B, C, D: Int64);
procedure sub_00610938(var A, B, C, D: Integer); stdcall;
implementation
procedure dep_00607B60(var A, B, C, D: Int64); begin end;
procedure sub_00610938(var A, B, C, D: Integer); stdcall;
var L8, L10, L18, L20: Int64;
begin
  dep_00607B60(L8, L10, L18, L20);
  A := L8 div $400;
  B := L10 div $400;
  C := L18 div $400;
  D := L20 div $400;
end;
end.
