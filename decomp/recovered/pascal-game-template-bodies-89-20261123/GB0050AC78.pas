unit GB0050AC78;
interface
type
TS8 = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TS8;
  Pad1: array[0..$34-$1D-1] of Byte;
  F34: Pointer;
  Pad2: array[0..$40-$38-1] of Byte;
  F40: Boolean;
  Pad3: array[0..$48-$41-1] of Byte;
  F48: Byte;
  procedure dep_0050A724;
  procedure dep_0050A7A0;
  procedure sub_0050AC78;
end;
implementation
procedure TX.dep_0050A724; begin end;
procedure TX.dep_0050A7A0; begin end;
procedure TX.sub_0050AC78;
begin
  if not (0 in F1C) then
    if (F48 in [1..2]) and not (4 in F1C) and (F34 <> nil) and F40 then dep_0050A724
    else dep_0050A7A0;
end;
end.
