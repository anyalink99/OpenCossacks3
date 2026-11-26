unit GB0057BB88;
interface
type
TCursor = -32768..32767;
TW = class(TObject)
  procedure dep_0048BD40(V: TCursor);
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TW;
  Pad1: array[0..$E8-$60-1] of Byte;
  FE8: TCursor;
  procedure sub_0057BB88(V: TCursor);
end;
implementation
procedure TW.dep_0048BD40(V: TCursor); begin end;
procedure TX.sub_0057BB88(V: TCursor);
begin
  if V <> FE8 then begin
    FE8 := V;
    if F5C <> nil then F5C.dep_0048BD40(V);
  end;
end;
end.
