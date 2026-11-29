unit GB0060E0AC_P5;
{@KEY 0060E0AC} {@SYM UIntToStr} {@NOTE hand-written: script binding UIntToStr, pascal convention, Str of a Cardinal into the AnsiString Result}
interface
function UIntToStr(const n: Pointer): string; pascal;
implementation
function UIntToStr(const n: Pointer): string; pascal;
begin
  Str(PCardinal(n)^, Result);
end;
end.
