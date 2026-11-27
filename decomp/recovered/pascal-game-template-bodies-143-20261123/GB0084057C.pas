unit GB0084057C;
interface
type
TR8 = record A, B: Integer; end;
TR16 = record A, B, C, D: Integer; end;
TC00837D60 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  GC, G10: Integer; G14: TR8; G1C: TR8;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10: Integer; F14: TR8; F1C: TR8;
  procedure dep_00839454(Source: TObject);
  procedure sub_0084057C(Source: TObject);
end;
implementation
procedure TX.dep_00839454(Source: TObject); begin end;
procedure TX.sub_0084057C(Source: TObject);
begin
  dep_00839454(Source);
  if (Source <> nil) and (Source is TC00837D60) then
    begin
      F10 := TC00837D60(Source).G10; FC := TC00837D60(Source).GC; F14 := TC00837D60(Source).G14; F1C := TC00837D60(Source).G1C;
    end;
end;
end.
