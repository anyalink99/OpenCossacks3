unit GB0057A96C;
interface
function dep_00408E44(Show: LongBool): Integer; stdcall;
procedure M(B: Boolean);
implementation
function dep_00408E44(Show: LongBool): Integer; stdcall; begin Result := 0; end;
procedure M(B: Boolean);
begin
  dep_00408E44(B);
end;
end.
