unit GB00605074;
interface
type
TL = class(TObject)
  function dep_00604B34(A: Integer): Pointer;
  procedure dep_00604B60(A: Integer);
  function dep_00425DDC: Integer;
end;
{$A1}
TX = class(TObject)
  Pad: array[0..$14-4-1] of Byte;
  F14: TL;
  Pad2: array[0..$34-$18-1] of Byte;
  F34: Boolean;
  Pad3: array[0..$58-$35-1] of Byte;
  F58: Integer;
  procedure dep_00604EF8;
  function sub_00605074(A: Integer): Pointer;
end;
{$A8}
implementation
function TL.dep_00604B34(A: Integer): Pointer; begin Result := nil; end;
procedure TL.dep_00604B60(A: Integer); begin end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.dep_00604EF8; begin end;
function TX.sub_00605074(A: Integer): Pointer;
begin
  Result := nil;
  if F34 then Exit;
  if F14.dep_00604B34(A) <> nil then
  begin
    F14.dep_00604B60(A);
    if F58 < 0 then Exit;
    if A = 0 then
    begin
      if F14.dep_00425DDC > 0 then F58 := 0 else F58 := -1;
    end
    else if A = F14.dep_00425DDC then
    begin
      Dec(A);
      F58 := A;
    end
    else
      F58 := A;
    Result := F14.dep_00604B34(F58);
  end;
  dep_00604EF8;
end;
end.
