unit GB00795DC0;
interface
type
TX = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: Single;
  FEC: Single;
  FF0: Single;
  FF4: Byte;
  FF5: Boolean;
  procedure sub_00795DC0(V: Single);
end;
implementation
procedure TX.sub_00795DC0(V: Single);
begin
  FE8 := V;
  if FE8 < 0 then FE8 := 0;
  if (FF0 > FE8) and FF5 then begin
    FF0 := 0;
    FF5 := False;
  end;
end;
end.
