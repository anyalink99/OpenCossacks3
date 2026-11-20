program ABI;

{$APPTYPE CONSOLE}

uses XSoundLibrary;

begin
  if SizeOf(Pointer) <> 4 then Halt(1);
  if SizeOf(AnsiString) <> 4 then Halt(2);
  if Cardinal(@TSourceView(Pointer($10000)).SoundName) - $10000 <> $3C then Halt(3);
end.
