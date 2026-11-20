program ABI;

{$APPTYPE CONSOLE}

uses XSoundControls;

const
  Base = $10000;

begin
  if SizeOf(Pointer) <> 4 then Halt(1);
  if SizeOf(AnsiString) <> 4 then Halt(2);
  if SizeOf(Boolean) <> 1 then Halt(3);
  if SizeOf(Single) <> 4 then Halt(4);
  if SizeOf(TSourceFlags) <> 1 then Halt(5);
  if Cardinal(@TSourceView(Pointer(Base)).Sample) - Base <> $10 then Halt(6);
  if Cardinal(@TSourceView(Pointer(Base)).LibraryName) - Base <> $34 then Halt(7);
  if Cardinal(@TSourceView(Pointer(Base)).LibraryRef) - Base <> $38 then Halt(8);
  if Cardinal(@TSourceView(Pointer(Base)).SoundName) - Base <> $3C then Halt(9);
  if Cardinal(@TSourceView(Pointer(Base)).Flags) - Base <> $40 then Halt(10);
  if Cardinal(@TLibraryView(Pointer(Base)).Name) - Base <> $08 then Halt(11);
  if Cardinal(@TLibraryView(Pointer(Base)).Samples) - Base <> $30 then Halt(12);
  if Cardinal(@TSampleView(Pointer(Base)).Requested) - Base <> $45 then Halt(13);
end.
