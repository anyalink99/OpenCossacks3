unit GB00770C4C;
interface
type
TQ = class(TObject)
  F4: Single;
  F8: TObject;
end;
TPArr = array[0..0] of TQ;
PPArr = ^TPArr;
TL = class(TObject)
  F4: Pointer;
  F8: PPArr;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TX = class(TObject)
  Pad: array[0..$38C-4-1] of Byte;
  F38C: TL;
  procedure sub_00770C4C(var DT: Double);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TX.sub_00770C4C(var DT: Double);
var I: Integer; O: TQ;
begin
  for I := F38C.FC - 1 downto 0 do
  begin
    O := F38C.F8^[I];
    O.F4 := O.F4 - DT;
    if O.F4 <= 0 then
    begin
      O.F8.Free;
      O.Free;
      F38C.dep_0089DE54(I);
    end;
  end;
end;
end.
