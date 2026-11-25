unit GB00604D7C;
interface
type
TR = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042955C: Boolean;
  function dep_0042AD70: AnsiString;
  function dep_00429E04: Extended;
  procedure dep_004294D4(var Buf; Count: Integer);
end;
TM68 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Double;
end;
TM5C = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TM68;
end;
TT = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TM5C;
end;
TA = class(TObject)
  F4: TT;
end;
TB = class(TObject)
  F4: TA;
end;
TO18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TB;
end;
TQ = class(TObject)
  procedure dep_00604948(R: TR);
end;
TX = class(TObject)
  F4: TO18;
  Pad0: array[0..$10-$8-1] of Byte;
  F10: Boolean;
  F11: Byte;
  Pad1: array[0..$18-$12-1] of Byte;
  F18: Double;
  F20: Double;
  F28: Double;
  Pad2: array[0..$34-$30-1] of Byte;
  F34: Boolean;
  F35: Boolean;
  Pad3: array[0..$38-$36-1] of Byte;
  F38: AnsiString;
  Pad4: array[0..$58-$3C-1] of Byte;
  F58: Integer;
  procedure dep_00604FD4;
  function dep_0060588C: TQ;
  procedure dep_00605438;
  procedure dep_0060500C(N: Integer);
  procedure dep_00604F40(B: Boolean);
  procedure dep_00604EF8;
  procedure sub_00604D7C(R: TR);
end;
implementation
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
function TR.dep_0042AD70: AnsiString; begin Result := ''; end;
function TR.dep_00429E04: Extended; begin Result := 0; end;
procedure TR.dep_004294D4(var Buf; Count: Integer); begin end;
procedure TQ.dep_00604948(R: TR); begin end;
procedure TX.dep_00604FD4; begin end;
function TX.dep_0060588C: TQ; begin Result := nil; end;
procedure TX.dep_00605438; begin end;
procedure TX.dep_0060500C(N: Integer); begin end;
procedure TX.dep_00604F40(B: Boolean); begin end;
procedure TX.dep_00604EF8; begin end;
procedure TX.sub_00604D7C(R: TR);
var D: Double; A: TA; T: TT; I: Integer;
begin
  dep_00604FD4;
  R.dep_0042A020;
  if R.dep_0042955C then begin
    F38 := R.dep_0042AD70;
    F18 := R.dep_00429E04;
    F20 := R.dep_00429E04;
    A := F4.F18.F4;
    if A <> nil then T := A.F4 else T := nil;
    if T <> nil then begin
      D := F20 - F18;
      F20 := T.F5C.F68.F50;
      F18 := F20 - D;
    end;
    F28 := R.dep_00429E04;
    F34 := R.dep_0042955C;
    F35 := R.dep_0042955C;
    F58 := R.dep_0042A020;
    R.dep_004294D4(F11, 1);
    for I := 0 to R.dep_0042A020 - 1 do dep_0060588C.dep_00604948(R);
    dep_00605438;
    dep_0060500C(F58);
    dep_00604F40(R.dep_0042955C);
  end else begin
    F35 := False;
    F58 := -1;
    F10 := False;
    F11 := 1;
  end;
  dep_00604EF8;
end;
end.
