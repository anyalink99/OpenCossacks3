unit GB007C2EBC;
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
  function sub_007C2EBC: Integer;
end;
implementation
function TX.sub_007C2EBC: Integer;
var Mid, Cnt: Integer; Found: Boolean; R, C, K: Integer;
begin
  if (F4C < 0) or (F54 < 0) then begin
    Mid := (F44 + F48 + 1) div 2;
    F4C := 0;
    F54 := 0;
    for R := F40 downto F3C do begin
      C := F44;
      Cnt := 0;
      while (C >= F48) and (F4^[C]^[R] = 0) do Dec(C);
      while C >= F48 do begin
        if F4^[C]^[R] = 0 then begin
          Found := False;
          for K := C - 1 downto F48 do
            if F4^[K]^[R] <> 0 then begin
              if C - K > F4C then F4C := C - K;
              Found := True;
              C := K;
              Break;
            end;
          if not Found then Break;
        end;
        if F4^[C]^[R] <> 0 then
          if C >= Mid then Inc(Cnt) else Dec(Cnt);
        Dec(C);
      end;
      if Abs(Cnt) > F54 then F54 := Abs(Cnt);
    end;
  end;
  Result := F4C;
end;
end.
