unit GB00732D8C;
interface
type
TS = class(TObject)
  procedure dep_005B4620(const Buf; Count: Integer);
  procedure dep_005B479C(W: Word);
  procedure dep_005B4568;
  procedure dep_005B4874(B: Byte);
  procedure dep_005B4574;
end;
{$A1}
T14 = class(TObject)
  Pad0: array[0..$9-$4-1] of Byte;
  F9: Byte;
  Pad1: array[0..$10-$A-1] of Byte;
  F10: Word;
  Pad2: array[0..$1C-$12-1] of Byte;
  F1C: Byte;
  Pad3: array[0..$30-$1D-1] of Byte;
  F30: Word;
  Pad4: array[0..$34-$32-1] of Byte;
  F34: Word;
  Pad5: array[0..$38-$36-1] of Byte;
  F38: Byte;
  F39: Byte;
  F3A: Byte;
end;
TA = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: T14;
end;
TX = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..$F0-$E9-1] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..$F4-$F2-1] of Byte;
  FF4: TS;
  Pad4: array[0..$130-$F8-1] of Byte;
  F130: Boolean;
  F131: Boolean;
  procedure dep_007341A4(S: TS; A: TA);
  function sub_00732D8C(A: TA): Boolean;
end;
{$A8}
procedure dep_008CE250(B: Boolean; const S: AnsiString);
implementation
procedure TS.dep_005B4620(const Buf; Count: Integer); begin end;
procedure TS.dep_005B479C(W: Word); begin end;
procedure TS.dep_005B4568; begin end;
procedure TS.dep_005B4874(B: Byte); begin end;
procedure TS.dep_005B4574; begin end;
procedure TX.dep_007341A4(S: TS; A: TA); begin end;
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
function TX.sub_00732D8C(A: TA): Boolean;
var V0, V1, V2: Byte;
begin
  Result := True;
  if (FF1 <> 0) and F130 and F131 then
  begin
    if FF1 = 1 then
    begin
      Result := FF0 = 1;
      Exit;
    end
    else if FF1 = 3 then
    begin
      if FE8 <> 3 then
      begin
        Result := True;
        Exit;
      end;
      if not (F1C in [2, 3]) then
        if FF0 = 0 then Result := False
        else
        begin
          Result := True;
          Exit;
        end;
    end
    else dep_008CE250(FF1 = 2, '');
    V2 := 5;
    FF4.dep_005B4620(V2, 1);
    dep_007341A4(FF4, A);
    FF4.dep_005B479C(A.F14.F10);
    V0 := A.F14.F1C;
    FF4.dep_005B4620(V0, 1);
    FF4.dep_005B479C(A.F14.F30);
    FF4.dep_005B479C(A.F14.F34);
    V1 := A.F14.F3A;
    FF4.dep_005B4620(V1, 1);
    FF4.dep_005B4568;
    FF4.dep_005B4874(A.F14.F39);
    FF4.dep_005B4874(A.F14.F38);
    FF4.dep_005B4874(A.F14.F9);
    FF4.dep_005B4574;
  end;
end;
end.
