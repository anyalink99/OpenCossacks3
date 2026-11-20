program ABI;
{$APPTYPE CONSOLE}
uses XSoundProbe;
begin
 if SizeOf(Single)<>4 then Halt(1);
 if Cardinal(@TEmitterView(Pointer($10000)).Source)-$10000<>$18 then Halt(2);
 if Cardinal(@TSourceView(Pointer($10000)).Radius)-$10000<>$4C then Halt(3);
 if Cardinal(@TSourceView(Pointer($10000)).MaxRadius)-$10000<>$50 then Halt(4);
 if SizeOf(TEmitterView(Pointer($10000)).Source)<>4 then Halt(5);
end.
