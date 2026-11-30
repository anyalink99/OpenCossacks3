unit GB00416A34_OUT2;

interface

function StrCopy_Sha_Pas(Dest: PChar; const Source: PChar): PChar;

implementation

{ FastCode StrCopy, Pascal version: copy the null-terminated Source to Dest
  and return Dest.  Source is turned into its distance from Dest, so one
  pointer walks both strings; the loop is unrolled 32 times. }
function StrCopy_Sha_Pas(Dest: PChar; const Source: PChar): PChar;
var
  Delta: Integer;
  Ch: Char;
begin
  Delta := Integer(Source);
  Result := Dest;
  Dec(Delta, Integer(Dest));
  repeat
    Ch := Dest[Delta]; Dest[0] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 1]; Dest[1] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 2]; Dest[2] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 3]; Dest[3] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 4]; Dest[4] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 5]; Dest[5] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 6]; Dest[6] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 7]; Dest[7] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 8]; Dest[8] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 9]; Dest[9] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 10]; Dest[10] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 11]; Dest[11] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 12]; Dest[12] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 13]; Dest[13] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 14]; Dest[14] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 15]; Dest[15] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 16]; Dest[16] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 17]; Dest[17] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 18]; Dest[18] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 19]; Dest[19] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 20]; Dest[20] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 21]; Dest[21] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 22]; Dest[22] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 23]; Dest[23] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 24]; Dest[24] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 25]; Dest[25] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 26]; Dest[26] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 27]; Dest[27] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 28]; Dest[28] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 29]; Dest[29] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 30]; Dest[30] := Ch; if Ch = #0 then Break;
    Ch := Dest[Delta + 31]; Dest[31] := Ch;
    Inc(Dest, 32);
  until Ch = #0;
end;

end.
