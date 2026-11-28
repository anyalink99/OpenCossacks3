unit GB004040BC;
interface
procedure FPower10;
implementation
procedure FPower10;
asm
  JMP System.@Pow10
end;
end.
