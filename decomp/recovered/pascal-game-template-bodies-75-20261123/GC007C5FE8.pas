unit GC007C5FE8;
interface
type
T90 = class(TObject)
  procedure dep_00761BF8(O: TObject; const A, B: AnsiString);
end;
T50 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: T90;
end;
TG = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
end;
var dep_008FA508: TG;
implementation
procedure T90.dep_00761BF8(O: TObject; const A, B: AnsiString); begin end;
end.
