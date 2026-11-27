unit GB007C2DBC;
interface
type
TIA = array[0..100000] of Integer;
PIA = ^TIA;
TRA = array[0..100000] of PIA;
PRA = ^TRA;
TX = class(TObject)
  F4: PRA;
  Pad8: array[8..$3B] of Byte;
  F3C, F40, F44, F48, F4C, F50, F54, F58: Integer;
  function sub_007C2DBC: Integer;
end;
implementation
function TX.sub_007C2DBC: Integer;
var Mid, Cnt: Integer; Found: Boolean; R, C, K: Integer;
begin
  if (F50 < 0) or (F58 < 0) then begin
    Mid := (F40 + F3C + 1) div 2;
    F50 := 0;
    F58 := 0;
    for R := F44 downto F48 do begin
      C := F40;
      Cnt := 0;
      while (C >= F3C) and (F4^[R]^[C] = 0) do Dec(C);
      while C >= F3C do begin
        if F4^[R]^[C] = 0 then begin
          Found := False;
          for K := C - 1 downto F3C do
            if F4^[R]^[K] <> 0 then begin
              if C - K > F50 then F50 := C - K;
              C := K;
              Found := True;
              Break;
            end;
          if not Found then Break;
        end;
        if F4^[R]^[C] <> 0 then
          if C >= Mid then Inc(Cnt) else Dec(Cnt);
        Dec(C);
      end;
      if Abs(Cnt) > F58 then F58 := Abs(Cnt);
    end;
  end;
  Result := F50;
end;
end.
