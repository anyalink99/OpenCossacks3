unit GB005780E8;
interface
type
TX = class(TObject)
  Pad: array[4..$57] of Byte;
  F58: array of Integer;
  procedure sub_005780E8(V: Integer);
end;
implementation
procedure TX.sub_005780E8(V: Integer);
var I: Integer;
begin
  I := 0;
  while I < Length(F58) do begin
    if F58[I] = V then begin
      I := I + 2;
      while I < Length(F58) do begin
        F58[I - 2] := F58[I];
        Inc(I);
      end;
      SetLength(F58, Length(F58) - 2);
      Break;
    end;
    I := I + 2;
  end;
end;
end.
