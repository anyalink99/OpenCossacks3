unit GB00569C98;
interface
type
{$A1}
TA = class(TObject)
  Pad0: array[0..$98-$4-1] of Byte;
  F98: TObject;
  Pad1: array[0..$124-$9C-1] of Byte;
  F124: Integer;
  Pad2: array[0..$12C-$128-1] of Byte;
  F12C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA;
  Pad1: array[0..$B0-$A4-1] of Byte;
  FB0: Integer;
  FB4: Integer;
  Pad2: array[0..$BC-$B8-1] of Byte;
  FBC: Integer;
  Pad3: array[0..$CC-$C0-1] of Byte;
  FCC: Integer;
  procedure sub_00569C98;
end;
{$A8}
function dep_004A6E54(V, Mn, Mx: Integer): Integer;
implementation
function dep_004A6E54(V, Mn, Mx: Integer): Integer; begin end;
procedure TX.sub_00569C98;
begin
  if FBC > -1 then
  begin
    if FBC = FB4 then
    begin
      FBC := -1;
      if FA0.F98 = Self then FA0.F124 := FBC;
      Exit;
    end;
    if (FB0 - FB4 < FCC - FBC) and (FB0 - FB4 > 0) then
    begin
      FCC := dep_004A6E54(FB0 - FB4 + FBC, FBC, FCC);
      if FA0.F98 = Self then FA0.F12C := FCC;
    end;
  end;
end;
end.
