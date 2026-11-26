unit GB006BCEE0;
interface
type
T16 = array[0..15] of Byte;
PB16 = ^T16;
TX = class(TObject)
  procedure sub_006BCEE0(D: PB16; var S: AnsiString);
end;
var dep_008FA3B4: array[0..15] of Char;
implementation
procedure TX.sub_006BCEE0(D: PB16; var S: AnsiString);
var I: Integer;
begin
  SetString(S, nil, 32);
  for I := 0 to 15 do begin
    S[I * 2 + 1] := dep_008FA3B4[D^[I] shr 4];
    S[I * 2 + 2] := dep_008FA3B4[D^[I] and $F];
  end;
end;
end.
