unit GC006B8CDC;
interface
type
TR8 = record Lo, Hi: Integer; end;
TY = class(TObject)
  F4: AnsiString;
  Pad0: array[0..$20-9] of Byte;
  F20: TR8;
  Pad1: array[0..$30-$28-1] of Byte;
  F30: Integer;
  F34: Byte;
  F38: AnsiString;
  F3C: AnsiString;
  Pad2: array[0..3] of Byte;
  F44: Integer;
  Pad3: array[0..$54-$48-1] of Byte;
  F54: AnsiString;
  Pad4: array[0..3] of Byte;
  F5C: Byte;
end;
TX = class(TObject)
  F4: AnsiString;
  F8: TR8;
  F10: TY;
  F14: Byte;
  function dep_00892900: AnsiString;
  function dep_00892978: Integer;
  function dep_00893154: Byte;
end;
TR = class(TObject)
  function dep_008933A4(Id: Integer): TX;
end;
TG = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TR;
end;
var dep_008F4D44: TG;
implementation
function TX.dep_00892900: AnsiString; begin Result := ''; end;
function TX.dep_00892978: Integer; begin Result := 0; end;
function TX.dep_00893154: Byte; begin Result := 0; end;
function TR.dep_008933A4(Id: Integer): TX; begin Result := nil; end;
end.
