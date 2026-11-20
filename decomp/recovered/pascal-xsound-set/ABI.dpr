program ABI;
{$APPTYPE CONSOLE}
uses XSoundSet;
begin
 if SizeOf(Single)<>4 then Halt(1);
 if SizeOf(Integer)<>4 then Halt(2);
 if SizeOf(Pointer)<>4 then Halt(3);
end.
