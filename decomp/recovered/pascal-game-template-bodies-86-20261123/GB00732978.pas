unit GB00732978;
interface
type
TF4 = class(TObject)
  procedure dep_005B4620(var B: Byte; C: Integer);
  procedure dep_005B479C(W: Word);
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..$F0-$E9-1] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..1] of Byte;
  FF4: TF4;
  Pad4: array[0..$130-$F8-1] of Byte;
  F130: Boolean;
  F131: Boolean;
  procedure dep_007341A4(F: TF4; P: Pointer);
  function sub_00732978(P1: Pointer; P2: Integer): Boolean;
end;
procedure dep_008CE250(B: Boolean; I: Integer);
implementation
procedure TF4.dep_005B4620(var B: Byte; C: Integer); begin end;
procedure TF4.dep_005B479C(W: Word); begin end;
procedure TX.dep_007341A4(F: TF4; P: Pointer); begin end;
procedure dep_008CE250(B: Boolean; I: Integer); begin end;
function TX.sub_00732978(P1: Pointer; P2: Integer): Boolean;
var B: Byte;
begin
  Result := True;
  if (FF1 <> 0) and F130 and F131 then begin
    if FF1 = 1 then begin
      Result := FF0 = 1;
      Exit;
    end else if FF1 = 3 then begin
      if FE8 <> 3 then begin
        Result := True;
        Exit;
      end;
      if not (F1C in [2, 3]) then begin
        Result := FF0 = 1;
        Exit;
      end;
    end else
      dep_008CE250(FF1 = 2, 0);
    B := 12;
    FF4.dep_005B4620(B, 1);
    dep_007341A4(FF4, P1);
    FF4.dep_005B479C(P2);
  end;
end;
end.
