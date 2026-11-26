unit GB007ED510;
interface
type
TB64 = record D: array[0..15] of Integer; end;
TR = class(TObject)
  F4: Integer;
  F8: TB64;
end;
TL = class(TObject)
  function dep_008590EC: TR;
end;
TS = class(TObject)
  function dep_0042A020: Integer;
  procedure dep_004294D4(var Buf; N: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TL;
  procedure dep_007ED858;
  procedure dep_007ED83C;
  procedure sub_007ED510(S: TS);
end;
implementation
function TL.dep_008590EC: TR; begin Result := nil; end;
function TS.dep_0042A020: Integer; begin Result := 0; end;
procedure TS.dep_004294D4(var Buf; N: Integer); begin end;
procedure TX.dep_007ED858; begin end;
procedure TX.dep_007ED83C; begin end;
procedure TX.sub_007ED510(S: TS);
var Buf: TB64; N, I: Integer; R: TR;
begin
  dep_007ED858;
  N := S.dep_0042A020;
  if N > 0 then begin
    dep_007ED83C;
    for I := 0 to N - 1 do begin
      R := F44.dep_008590EC;
      R.F4 := S.dep_0042A020;
      S.dep_004294D4(Buf, 64);
      R.F8 := Buf;
    end;
  end;
end;
end.
