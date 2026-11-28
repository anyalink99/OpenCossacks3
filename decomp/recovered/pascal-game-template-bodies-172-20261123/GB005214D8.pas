unit GB005214D8;
interface
type
TS8 = set of 0..7;
TP005214D8 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..7] of Byte;
  F14: Byte;
  Pad1: array[0..10] of Byte;
  F20: Byte;
  F21: Byte;
  F22: Byte;
  F23: Byte;
  F24: Byte;
  F25: TS8;
end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
function dep_0051B28C(X: Integer): Byte;
procedure M(P: TP005214D8);
implementation
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean; begin Result := False; end;
function dep_0051B28C(X: Integer): Byte; begin Result := 0; end;
procedure M(P: TP005214D8);
var Len, I: Integer; Cont, B1, B2: Boolean; Ch: Char;
begin
Len := Length(P.F8);
I := 1;
Cont := True;
B1 := True;
B2 := True;
while I <= Len do begin
if Cont then begin
case UpCase(P.F8[I]) of
'S': if (Len - I >= 1) and (UpCase(P.F8[I + 1]) = 'T') then begin
Cont := False;
if (Len - I >= 2) and (P.F8[I + 2] in ['0'..'7']) then begin P.F24 := 4; P.F20 := 1; Include(P.F25, dep_0051B28C(Ord(P.F8[I + 2]) - 48)); Inc(I, 3); end
else begin P.F24 := 4; P.F20 := 1; P.F25 := [0..7]; Inc(I, 2); end;
end;
'X': if (Len - I >= 2) and (UpCase(P.F8[I + 1]) = 'M') and (UpCase(P.F8[I + 2]) = 'M') then begin
Cont := False;
if (Len - I >= 3) and (P.F8[I + 3] in ['0'..'7']) then begin P.F24 := 3; P.F20 := 1; Include(P.F25, dep_0051B28C(Ord(P.F8[I + 2]) - 48)); Inc(I, 4); end
else begin P.F24 := 3; P.F20 := 1; P.F25 := [0..7]; Inc(I, 3); end;
end;
'D': if (Len - I >= 1) and (UpCase(P.F8[I + 1]) = 'R') then begin
Cont := False;
if (Len - I >= 2) and (P.F8[I + 2] in ['0'..'7']) then begin P.F24 := 7; P.F20 := 1; Include(P.F25, dep_0051B28C(Ord(P.F8[I + 2]) - 48)); Inc(I, 3); end
else begin P.F24 := 7; P.F20 := 1; P.F25 := [0..7]; Inc(I, 2); end;
end;
'M': begin if (Len - I >= 1) and (UpCase(P.F8[I + 1]) = 'M') then begin
Cont := False;
if (Len - I >= 2) and (P.F8[I + 2] in ['0'..'7']) then begin P.F24 := 2; P.F20 := 1; Include(P.F25, dep_0051B28C(Ord(P.F8[I + 2]) - 48)); Inc(I, 3); end
else begin P.F24 := 2; P.F20 := 1; P.F25 := [0..7]; Inc(I, 2); end;
end;
if Cont then begin P.F20 := 2; Inc(I); Cont := False; end;
end;
'G': if (Len - I >= 1) and (UpCase(P.F8[I + 1]) = 'R') then begin
Cont := False;
if (Len - I >= 2) and (P.F8[I + 2] in ['0'..'7']) then begin P.F24 := 1; P.F20 := 1; Include(P.F25, dep_0051B28C(Ord(P.F8[I + 2]) - 48)); Inc(I, 3); end
else begin P.F24 := 1; P.F20 := 1; P.F25 := [0..7]; Inc(I, 2); end;
end;
'C': if (Len - I >= 1) and (P.F8[I + 1] = '_') then begin P.F20 := 3; Inc(I); Cont := False; end;
end;
if Cont then begin
if (Len - I + 1 >= 3) then begin
if dep_0040BE30(P.F8, 'eax') then begin Include(P.F25, 0); Cont := False; Inc(I, 3); end
else if dep_0040BE30(P.F8, 'ecx') then begin Include(P.F25, 1); Cont := False; Inc(I, 3); end
else if dep_0040BE30(P.F8, 'edx') then begin Include(P.F25, 2); Cont := False; Inc(I, 3); end
else if dep_0040BE30(P.F8, 'ebx') then begin Include(P.F25, 3); Cont := False; Inc(I, 3); end
else if dep_0040BE30(P.F8, 'esp') then begin Include(P.F25, 4); Cont := False; Inc(I, 3); end
else if dep_0040BE30(P.F8, 'ebp') then begin Include(P.F25, 5); Cont := False; Inc(I, 3); end
else if dep_0040BE30(P.F8, 'esi') then begin Include(P.F25, 6); Cont := False; Inc(I, 3); end
else if dep_0040BE30(P.F8, 'edi') then begin Include(P.F25, 7); Cont := False; Inc(I, 3); end;
if not Cont then P.F22 := 3;
end;
if Cont and (Len - I + 1 >= 2) then begin
if dep_0040BE30(P.F8, 'ax') then begin Include(P.F25, 0); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'cx') then begin Include(P.F25, 1); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'dx') then begin Include(P.F25, 2); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'bx') then begin Include(P.F25, 3); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'sp') then begin Include(P.F25, 4); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'bp') then begin Include(P.F25, 5); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'si') then begin Include(P.F25, 6); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'di') then begin Include(P.F25, 7); Cont := False; Inc(I, 2); end;
if not Cont then P.F22 := 2;
end;
if Cont and (Len - I + 1 >= 2) then begin
if dep_0040BE30(P.F8, 'al') then begin Include(P.F25, 0); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'cl') then begin Include(P.F25, 1); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'dl') then begin Include(P.F25, 2); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'bl') then begin Include(P.F25, 3); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'ah') then begin Include(P.F25, 4); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'ch') then begin Include(P.F25, 5); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'dh') then begin Include(P.F25, 6); Cont := False; Inc(I, 2); end
else if dep_0040BE30(P.F8, 'bh') then begin Include(P.F25, 7); Cont := False; Inc(I, 2); end;
if not Cont then P.F22 := 1;
end;
if not Cont then begin B1 := False; B2 := False; P.F20 := 1; P.F24 := 1; end;
end;
if not Cont then Continue;
end;
if B2 then begin
Ch := P.F8[I];
if Ch = 'f' then begin P.F21 := 2; Inc(I); B2 := False; end
else if Ch = 'i' then begin P.F21 := 1; Inc(I); B2 := False; end;
if not B2 then begin if Cont then Exit; Continue; end;
end;
if not B1 then Break;
if P.F8[I] = '_' then begin
if Len - I >= 2 then begin
if (P.F8[I + 1] = '1') and (P.F8[I + 2] = '6') then begin P.F22 := 2; B1 := False; Inc(I, 3); end
else if (P.F8[I + 1] = '3') and (P.F8[I + 2] = '2') then begin P.F22 := 3; B1 := False; Inc(I, 3); end
else if (P.F8[I + 1] = '6') and (P.F8[I + 2] = '4') then begin P.F22 := 4; B1 := False; Inc(I, 3); end
else if (P.F8[I + 1] = '8') and (P.F8[I + 2] = '0') then begin P.F22 := 5; B1 := False; Inc(I, 3); end;
end;
if B1 and (Len - I >= 1) and (P.F8[I + 1] = '8') then begin P.F22 := 1; B1 := False; Inc(I, 2); end;
if B1 and (Len - I >= 3) then begin
Ch := P.F8[I + 1];
if (Ch = '1') and (Ch = '2') and (Ch = '8') then begin P.F22 := 6; B1 := False; Inc(I, 4); end;
end;
end;
if B1 then Break;
B2 := False;
if Cont then Exit;
end;
if not Cont and (Len = I - 1) then P.F14 := 6;
end;
end.
