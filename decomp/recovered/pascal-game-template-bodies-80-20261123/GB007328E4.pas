unit GB007328E4;
interface
type
TF4 = class(TObject)
  procedure dep_005B4620(var Buf; Count: Integer);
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
  FF4: TF4;
  Pad4: array[0..$130-$F8-1] of Byte;
  F130: Boolean;
  F131: Boolean;
  procedure dep_007341A4(A: TF4; P: Pointer);
  function sub_007328E4(P: Pointer): Boolean;
end;
procedure dep_008CE250(B: Boolean; X: Integer);
implementation
procedure TF4.dep_005B4620(var Buf; Count: Integer); begin end;
procedure TX.dep_007341A4(A: TF4; P: Pointer); begin end;
procedure dep_008CE250(B: Boolean; X: Integer); begin end;
function TX.sub_007328E4(P: Pointer): Boolean;
var L: Byte;
begin
  Result := True;
  if (FF1 <> 0) and F130 and F131 then
    if FF1 = 1 then
      Result := FF0 = 1
    else
    begin
      if FF1 = 3 then
      begin
        if FE8 <> 3 then
        begin
          Result := True;
          Exit;
        end;
        case F1C of
          2..3: ;
        else
          Result := FF0 = 1;
          Exit;
        end;
      end
      else
        dep_008CE250(FF1 = 2, 0);
      L := 11;
      FF4.dep_005B4620(L, 1);
      dep_007341A4(FF4, P);
    end;
end;
end.
