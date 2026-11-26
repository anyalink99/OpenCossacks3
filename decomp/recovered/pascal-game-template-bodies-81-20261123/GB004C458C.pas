unit GB004C458C;
interface
type
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_00424DAC(Item: Pointer): Integer;
  procedure dep_00424BF0(Index: Integer);
  procedure dep_00424DCC(Index: Integer; Item: Pointer);
end;
TQ = class(TObject)
  F4: Pointer;
  F8: TL;
end;
TX = class(TObject)
  F4: TQ;
  function dep_004C45E8: Integer;
  procedure sub_004C458C(Value: Integer);
end;
implementation
function TL.dep_00424DAC(Item: Pointer): Integer; begin Result := 0; end;
procedure TL.dep_00424BF0(Index: Integer); begin end;
procedure TL.dep_00424DCC(Index: Integer; Item: Pointer); begin end;
function TX.dep_004C45E8: Integer; begin Result := 0; end;
procedure TX.sub_004C458C(Value: Integer);
var I, C: Integer;
begin
  if F4 <> nil then
  begin
    I := F4.F8.dep_00424DAC(Self);
    if Value < 0 then Value := 0;
    C := F4.F8.F8;
    if Value >= C then Value := C - 1;
    if Value <> dep_004C45E8 then
    begin
      F4.F8.dep_00424BF0(I);
      F4.F8.dep_00424DCC(Value, Self);
    end;
  end;
end;
end.
