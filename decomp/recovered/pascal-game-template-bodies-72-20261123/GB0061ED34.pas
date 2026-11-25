unit GB0061ED34;
interface
type
TVec = record X, Y, Z: Single; end;
TWr = class(TObject)
  procedure dep_0042C238(I: Integer);
  procedure dep_0042C108(S: Single);
  procedure dep_0042B928(const Buf; Count: Integer);
  procedure dep_0042DA78(const S: AnsiString);
end;
TOb = class(TObject)
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
end;
TC007C3160 = class(TOb)
  Pad0: array[0..$174-5] of Byte;
  F174: Integer;
end;
TP0061ED34 = class(TObject)
  procedure dep_004CC59C(W: TWr);
end;
TV0061ED34 = class(TP0061ED34)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: TVec;
  F1C: TVec;
  F28: Single;
  F2C: Single;
  F30: Byte;
  Pad1: array[0..2] of Byte;
  F34: TVec;
  F40: TVec;
  F4C: TOb;
  F50: AnsiString;
  F54: TC007C3160;
  F58: Single;
  procedure sub_0061ED34(W: TWr);
end;
implementation
procedure TWr.dep_0042C238(I: Integer); begin end;
procedure TWr.dep_0042C108(S: Single); begin end;
procedure TWr.dep_0042B928(const Buf; Count: Integer); begin end;
procedure TWr.dep_0042DA78(const S: AnsiString); begin end;
function TOb.dep_007C7E58: AnsiString; begin end;
function TOb.dep_007C7D48: AnsiString; begin end;
procedure TP0061ED34.dep_004CC59C(W: TWr); begin end;
procedure TV0061ED34.sub_0061ED34(W: TWr);
begin
  dep_004CC59C(W);
  W.dep_0042C238(0);
  W.dep_0042C108(FC);
  W.dep_0042B928(F10, 12);
  W.dep_0042B928(F1C, 12);
  W.dep_0042C108(F28);
  W.dep_0042C108(F2C);
  W.dep_0042B928(F34, 12);
  W.dep_0042B928(F40, 12);
  W.dep_0042B928(F30, 1);
  if (F4C <> nil) and (F4C is TC007C3160) then
  begin
    W.dep_0042C238(TC007C3160(F4C).F174);
    W.dep_0042DA78(F4C.dep_007C7E58);
    W.dep_0042DA78(F4C.dep_007C7D48);
  end
  else
  begin
    W.dep_0042C238(0);
    W.dep_0042DA78('');
    W.dep_0042DA78('');
  end;
  W.dep_0042DA78(F50);
  if (F54 <> nil) and (F54 is TC007C3160) then
  begin
    W.dep_0042C238(F54.F174);
    W.dep_0042DA78(F54.dep_007C7E58);
    W.dep_0042DA78(F54.dep_007C7D48);
  end
  else
  begin
    W.dep_0042C238(0);
    W.dep_0042DA78('');
    W.dep_0042DA78('');
  end;
  W.dep_0042C108(F58);
end;
end.
