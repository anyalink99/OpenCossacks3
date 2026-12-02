unit GB008484AC_IXC;
//VA 008484AC
//SYM MakeInt64
//NOTE _Unit354 (C3 state helpers) MakeInt64: combines two 32-bit halves into an Int64
interface

function MakeInt64(Hi, Lo: Integer): Int64;

implementation

uses SysUtils;

{ The native unit is compiled with stack frames on: every routine of _Unit354
  (008484AC..0084851C) has a push ebp / mov ebp,esp frame, also the leaf ones. }
{$W+}

function MakeInt64(Hi, Lo: Integer): Int64;
var
  R: Int64;
begin
  Int64Rec(R).Hi := Hi;
  Int64Rec(R).Lo := Lo;
  Result := R;
end;

end.
