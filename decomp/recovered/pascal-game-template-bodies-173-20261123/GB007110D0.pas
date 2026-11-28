unit GB007110D0;
interface
type
TA = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: AnsiString;
  Pad1: array[0..$10-$C-1] of Byte;
  F10: AnsiString;
  procedure dep_0074F8FC(const S: AnsiString);
end;
TB = class(TObject)
  F4: AnsiString;
  procedure dep_007375EC(A, B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TA;
  Pad1: array[0..$190-$54-1] of Byte;
  F190: TB;
  Pad2: array[0..$1A5-$194-1] of Byte;
  F1A5: Boolean;
  procedure sub_007110D0;
end;
function dep_00891EE0: AnsiString;
function dep_0040D1C0(const S: AnsiString): AnsiString;
implementation
procedure TA.dep_0074F8FC(const S: AnsiString); begin end;
procedure TB.dep_007375EC(A, B: Boolean); begin end;
function dep_00891EE0: AnsiString; begin end;
function dep_0040D1C0(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_007110D0;
var L: AnsiString;
begin
  F50.F10 := F190.F4;
  if F1A5 then
    F50.dep_0074F8FC(F50.F8)
  else begin
    F50.dep_0074F8FC(dep_00891EE0 + dep_0040D1C0(F50.F8));
  end;
  F190.dep_007375EC(True, True);
end;
end.
