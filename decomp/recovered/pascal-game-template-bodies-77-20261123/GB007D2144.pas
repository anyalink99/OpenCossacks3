unit GB007D2144;
interface
type
TNotify = procedure(Sender: TObject) of object;
TV = class;
T104 = class(TObject)
  F4: Integer; F8: Integer;
end;
TV = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Single; F1C: Single;
  function dep_00872228: Integer;
  function dep_00872130(N: Integer): T104;
end;
TD4 = class(TObject)
  procedure dep_0086EDE0(E: TNotify);
end;
T8 = class(TObject)
  Pad: array[0..$D4-4-1] of Byte;
  FD4: TD4;
end;
TX = class(TObject)
  F4: Integer; F8: T8;
  Pad: array[0..$30-$C-1] of Byte;
  F30: Single;
  Pad1: array[0..$48-$34-1] of Byte;
  F48: Boolean;
  Pad2: array[0..$EC-$49-1] of Byte;
  FEC: TV;
  Pad3: array[0..$104-$F0-1] of Byte;
  F104: T104;
  Pad4: array[0..$10C-$108-1] of Byte;
  F10C: Single;
  Pad5: array[0..$11C-$110-1] of Byte;
  F11C: Integer;
  Pad6: array[0..$12C-$120-1] of Byte;
  F12C: Integer;
  procedure dep_007D5AF0(V: Single);
  procedure dep_007D4730(Sender: TObject);
  procedure sub_007D2144(V: TV);
end;
implementation
function TV.dep_00872228: Integer; begin Result := 0; end;
function TV.dep_00872130(N: Integer): T104; begin Result := nil; end;
procedure TD4.dep_0086EDE0(E: TNotify); begin end;
procedure TX.dep_007D5AF0(V: Single); begin end;
procedure TX.dep_007D4730(Sender: TObject); begin end;
procedure TX.sub_007D2144(V: TV);
var T: T104;
begin
  F11C := 0;
  if F12C < 0 then
  begin
    if (V <> FEC) and (V <> nil) and (FEC <> nil) then
    begin
      T := F104;
      if (T <> nil) and (V.dep_00872228 > T.F8) then
        F104 := V.dep_00872130(F104.F8)
      else
        F104 := V.dep_00872130(0);
    end;
    FEC := V;
    if FEC <> nil then
    begin
      if F30 < FEC.F18 then
        F30 := FEC.F18
      else if F30 > FEC.F1C then
        F30 := FEC.F1C;
      if F104 = nil then dep_007D5AF0(F10C);
    end;
    if (FEC <> nil) and F48 then
      F8.FD4.dep_0086EDE0(dep_007D4730)
    else
      F8.FD4.dep_0086EDE0(nil);
  end;
end;
end.
