unit GB007C8170;
interface
type
TA = class(TObject)
  procedure dep_00568820;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007C8170;
end;
implementation
procedure TA.dep_00568820; begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007C8170;
var I: Integer;
begin
  FA4.dep_00568820;
  for I := dep_004C9D90 - 1 downto 1 do dep_004C9D70(I).sub_007C8170;
end;
end.
