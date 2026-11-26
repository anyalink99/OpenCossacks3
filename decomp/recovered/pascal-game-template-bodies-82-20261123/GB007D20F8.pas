unit GB007D20F8;
interface
type
TX = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: TObject;
  Pad1: array[0..$FC-$F0-1] of Byte;
  FFC: Boolean;
  Pad2: array[0..$11C-$FD-1] of Byte;
  F11C: TObject;
  Pad3: array[0..$12C-$120-1] of Byte;
  F12C: Integer;
  function dep_007D1CF8: Boolean;
  procedure dep_007D2144(V: TObject);
  procedure sub_007D20F8(V: TObject);
end;
implementation
function TX.dep_007D1CF8: Boolean; begin Result := False; end;
procedure TX.dep_007D2144(V: TObject); begin end;
procedure TX.sub_007D20F8(V: TObject);
begin
  if (V <> FEC) and (F12C < 0) then
    if (V <> nil) and ((FEC = nil) or not dep_007D1CF8 or not FFC) then
      dep_007D2144(V)
    else
      F11C := V;
end;
end.
