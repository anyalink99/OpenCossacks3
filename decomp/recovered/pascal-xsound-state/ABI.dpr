program ABI;
{$APPTYPE CONSOLE}
uses XSoundState;
begin
 if SizeOf(Boolean)<>1 then Halt(1);
 if SizeOf(Integer)<>4 then Halt(2);
 if SizeOf(Pointer)<>4 then Halt(3);
 if Cardinal(@TSourceView(Pointer($10000)).KillOutOfRad)-$10000<>$0C then Halt(4);
 if Cardinal(@TSourceView(Pointer($10000)).RandomOffset)-$10000<>$54 then Halt(5);
 if Cardinal(@TEmitterView(Pointer($10000)).Source)-$10000<>$18 then Halt(6);
 if Cardinal(@TEmitterView(Pointer($10000)).Mute)-$10000<>$31 then Halt(7);
 if Cardinal(@TEmitterView(Pointer($10000)).Pause)-$10000<>$32 then Halt(8);
end.
