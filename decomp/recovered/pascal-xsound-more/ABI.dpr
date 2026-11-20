program ABI;
{$APPTYPE CONSOLE}
uses XSoundMore;
begin
 if SizeOf(Single)<>4 then Halt(1);
 if Cardinal(@TSourceView(Pointer($10000)).Priority)-$10000<>24 then Halt(2);
 if Cardinal(@TSourceView(Pointer($10000)).Volume)-$10000<>28 then Halt(3);
 if Cardinal(@TSourceView(Pointer($10000)).MinDistance)-$10000<>32 then Halt(4);
 if Cardinal(@TSourceView(Pointer($10000)).MaxDistance)-$10000<>36 then Halt(5);
 if Cardinal(@TSourceView(Pointer($10000)).InsideConeAngle)-$10000<>40 then Halt(6);
 if Cardinal(@TSourceView(Pointer($10000)).OutsideConeAngle)-$10000<>44 then Halt(7);
 if Cardinal(@TSourceView(Pointer($10000)).ConeOutsideVolume)-$10000<>48 then Halt(8);
 if Cardinal(@TSourceView(Pointer($10000)).NbLoops)-$10000<>68 then Halt(9);
 if Cardinal(@TSourceView(Pointer($10000)).Frequency)-$10000<>72 then Halt(10);
end.
