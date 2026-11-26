unit GB00732850;
interface
type
TS = class(TObject)
  procedure dep_005B4620(const Buf; Count: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..$F0-$E9-1] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..1] of Byte;
  FF4: TS;
  Pad4: array[0..$130-$F8-1] of Byte;
  F130: Boolean;
  F131: Boolean;
  procedure dep_007341A4(S: TS; P: TObject);
  function sub_00732850(P: TObject): Boolean;
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
implementation
procedure TS.dep_005B4620(const Buf; Count: Integer); begin end;
procedure TX.dep_007341A4(S: TS; P: TObject); begin end;
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
function TX.sub_00732850(P: TObject): Boolean;
var B: Byte;
begin
  Result := True;
  if (FF1 <> 0) and F130 and F131 then
  begin
    if FF1 = 1 then
    begin
      Result := FF0 = 1;
      Exit;
    end;
    if FF1 = 3 then
    begin
      if FE8 <> 3 then
      begin
        Result := True;
        Exit;
      end;
      if not (F1C in [2, 3]) then
      begin
        Result := FF0 = 1;
        Exit;
      end;
    end
    else
      dep_008CE250(FF1 = 2, '');
    B := 10;
    FF4.dep_005B4620(B, 1);
    dep_007341A4(FF4, P);
  end;
end;
end.
