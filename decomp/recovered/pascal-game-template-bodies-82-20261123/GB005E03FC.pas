unit GB005E03FC;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005E03D4(I: Integer): TI;
  function sub_005E03FC(const S: AnsiString): TI;
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_005E03D4(I: Integer): TI; begin Result := nil; end;
function TX.sub_005E03FC(const S: AnsiString): TI;
var I: Integer;
begin
  Result := nil;
  for I := 0 to dep_00425DDC - 1 do
    if dep_005E03D4(I).FC = S then begin
      Result := dep_005E03D4(I);
      Break;
    end;
end;
end.
