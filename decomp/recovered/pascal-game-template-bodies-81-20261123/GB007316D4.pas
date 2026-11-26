unit GB007316D4;
interface
type
TItem = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TL = class(TObject)
  F4: Pointer;
  F8: Pointer;
  FC: Integer;
  function dep_00730944(J: Integer): TItem;
end;
TA = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: TL;
end;
TM = class(TObject)
  function dep_0075D11C(A: Integer): Integer;
end;
TQ2 = class(TObject)
  Pad: array[0..$168-4-1] of Byte;
  F168: TM;
end;
TQ1 = class(TObject)
  Pad: array[0..$50-4-1] of Byte;
  F50: TQ2;
end;
TX = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: TQ1;
  function dep_00425DDC: Integer;
  function dep_00731360(I: Integer): TA;
  procedure sub_007316D4;
end;
implementation
function TL.dep_00730944(J: Integer): TItem; begin Result := nil; end;
function TM.dep_0075D11C(A: Integer): Integer; begin Result := 0; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00731360(I: Integer): TA; begin Result := nil; end;
procedure TX.sub_007316D4;
var I, J: Integer; O: TItem;
begin
  for I := 0 to dep_00425DDC - 1 do
    for J := 0 to dep_00731360(I).F18.FC - 1 do
    begin
      O := dep_00731360(I).F18.dep_00730944(J);
      O.FC := F18.F50.F168.dep_0075D11C(O.F4);
    end;
end;
end.
