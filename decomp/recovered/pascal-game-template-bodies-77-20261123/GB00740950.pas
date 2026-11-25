unit GB00740950;
interface
type
TA = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TAC = class of TA;
TB = class(TObject)
  Pad: array[0..$13-4-1] of Byte;
  F13: Boolean;
  constructor dep_0075E52C(A: Pointer);
end;
TBC = class of TB;
TC = class(TObject)
  constructor dep_0084929C;
end;
TCC = class of TC;
TE = class(TObject)
  constructor dep_00890780(A: Pointer);
end;
TEC = class of TE;
TXGameManager = class(TObject)
  F4: Pointer;
  Pad0: array[0..$F0-8-1] of Byte;
  FF0: TB; FF4: TC;
  Pad1: array[0..$100-$F8-1] of Byte;
  F100: TE; F104: Integer; F108: Integer; F10C: Single; F110: Single;
  Pad2: array[0..$11A-$114-1] of Byte;
  F11A: Boolean; F11B: Boolean;
  Pad3: array[0..$12C-$11C-1] of Byte;
  F12C: TA; F130: Integer;
  Pad4: array[0..$136-$134-1] of Byte;
  F136: Boolean; F137: Boolean;
  Pad5: array[0..$18C-$138-1] of Byte;
  F18C: TA; F190: Boolean;
  constructor Create(A: Pointer);
  procedure dep_00741258;
end;
var dep_0089D1DC: TAC; dep_0075DE4C: TBC; dep_00848A44: TCC; dep_00890314: TEC;
implementation
constructor TA.dep_0089DD0C; begin end;
constructor TB.dep_0075E52C(A: Pointer); begin end;
constructor TC.dep_0084929C; begin end;
constructor TE.dep_00890780(A: Pointer); begin end;
procedure TXGameManager.dep_00741258; begin end;
constructor TXGameManager.Create(A: Pointer);
begin
  F10C := 1;
  F110 := 0.5;
  F4 := A;
  F12C := dep_0089D1DC.dep_0089DD0C;
  FF0 := dep_0075DE4C.dep_0075E52C(F4);
  FF4 := dep_00848A44.dep_0084929C;
  F100 := dep_00890314.dep_00890780(nil);
  F108 := 0;
  F11A := False;
  F11B := True;
  F130 := 0;
  F136 := True;
  F137 := False;
  F18C := dep_0089D1DC.dep_0089DD0C;
  F18C.F18 := False;
  F190 := True;
  dep_00741258;
  FF0.F13 := True;
end;
end.
