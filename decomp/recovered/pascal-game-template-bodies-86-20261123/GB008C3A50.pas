unit GB008C3A50;
interface
type
TX = class;
TXArr = array[0..1023] of TX;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TXArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$57-5] of Byte;
  F57: Boolean;
  procedure dep_008C3A10;
  procedure sub_008C3A50;
end;
var
  dep_009059BC: TX;
  dep_009059C0: TL;
implementation
procedure TX.dep_008C3A10; begin end;
procedure TX.sub_008C3A50;
var
  I: Integer;
begin
  if (dep_009059BC = Self) and (dep_009059C0 <> nil) then
    for I := 0 to dep_009059C0.FC - 1 do begin
      if ((dep_009059C0.F8^[I]) <> Self) and (dep_009059C0.F8^[I]).F57 then begin
        (dep_009059C0.F8^[I]).dep_008C3A10;
        Break;
      end;
    end;
end;
end.
