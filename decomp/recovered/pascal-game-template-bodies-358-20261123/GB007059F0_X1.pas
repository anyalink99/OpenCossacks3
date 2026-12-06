unit GB007059F0_X1;
{ SYM CallArgs0 }
interface

{ XDMScript: calls a native stdcall routine with the given arguments, pushed right to left by an asm statement,
  and a nil first argument. }
procedure CallArgs0(Proc: Pointer; const Args: array of Pointer);

implementation

procedure CallArgs0(Proc: Pointer; const Args: array of Pointer);
var
  I: Integer;
  V: Pointer;
begin
  for I := Length(Args) - 1 downto 0 do
  begin
    V := Args[I];
    asm push V end;
  end;
  asm push 0; call Proc end;
end;

end.
