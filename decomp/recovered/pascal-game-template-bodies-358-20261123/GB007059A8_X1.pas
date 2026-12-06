unit GB007059A8_X1;
{ SYM CallArgs }
interface

{ XDMScript: calls a native stdcall routine with the given arguments, pushed right to left by an asm statement
  (Pascal cannot push a variable argument list). }
procedure CallArgs(Proc: Pointer; const Args: array of Pointer);

implementation

procedure CallArgs(Proc: Pointer; const Args: array of Pointer);
var
  I: Integer;
  V: Pointer;
begin
  for I := Length(Args) - 1 downto 0 do
  begin
    V := Args[I];
    asm push V end;
  end;
  asm call Proc end;
end;

end.
