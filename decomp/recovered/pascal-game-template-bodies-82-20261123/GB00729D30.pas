unit GB00729D30;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00729D08(I: Integer): TI;
  function sub_00729D30(const S: AnsiString): TI;
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00729D08(I: Integer): TI; begin Result := nil; end;
function TX.sub_00729D30(const S: AnsiString): TI;
var I: Integer;
begin
  Result := nil;
  for I := 0 to dep_00425DDC - 1 do
    if dep_00729D08(I).FC = S then begin
      Result := dep_00729D08(I);
      Break;
    end;
end;
end.
