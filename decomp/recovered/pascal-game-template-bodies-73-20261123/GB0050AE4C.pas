unit GB0050AE4C;
interface
type
TV = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Double;
  Pad1: array[0..$50-$40-1] of Byte;
  F50, F58, F60, F68, F70: Double;
  Pad2: array[0..$98-$78-1] of Byte;
  F98: Boolean;
  Pad3: array[0..$A8-$99-1] of Byte;
  FA8: Double;
  Pad4: array[0..$C0-$B0-1] of Byte;
  FC0, FC8: Double;
  FD0: Integer;
  function dep_0050B6A8: Double;
  procedure sub_0050AE4C;
end;
implementation
function TV.dep_0050B6A8: Double; begin Result := 0; end;
procedure TV.sub_0050AE4C;
var D: Double;
begin
  if F98 then begin
    if FD0 > 0 then
      FC0 := 1 / FD0 * F38
    else
      FC0 := dep_0050B6A8 - FC8;
    F50 := FC8;
    F58 := F58 + FC0 / F38;
    if FC0 > FC8 then FC0 := FC8;
    FA8 := FC8 - FC0;
  end else begin
    if FD0 > 0 then begin
      FC0 := 1 / FD0 * F38;
      FC8 := FC8 + FC0;
    end else begin
      FC8 := dep_0050B6A8;
      FC0 := FC8 - FA8;
    end;
  end;
  if (FC0 >= F68) and (FC0 >= F70) then begin
    if (F60 > 0) and (FC0 > F60) then begin
      if F98 then begin
        FC0 := F60;
        FA8 := FC8 - FC0;
      end else begin
        F58 := F58 + (FC0 - F60) / F38;
        FC0 := F60;
        FC8 := FA8 + FC0;
      end;
      F50 := FC8;
    end;
    D := FC0;
    if F70 > 0 then FC0 := F70;
    while D >= FC0 do begin
      FA8 := FA8 + FC0;
      if FC0 <= 0 then Break;
      D := D - FC0;
    end;
  end;
end;

end.
