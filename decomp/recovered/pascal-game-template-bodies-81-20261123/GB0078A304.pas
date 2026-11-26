unit GB0078A304;
interface
type
TI = class(TObject)
  Pad: array[0..$154-4-1] of Byte;
  F154: Integer;
end;
TL = class(TObject)
  F4: Pointer;
  F8: Pointer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TA = class(TObject)
  F4: Pointer;
  F8: TL;
end;
TB = class(TObject)
  procedure dep_0089E128;
end;
TX = class(TObject)
  F4: TB;
  function dep_0078A374: Integer;
  function dep_0078A03C(I: Integer): TA;
  procedure sub_0078A304;
end;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TB.dep_0089E128; begin end;
function TX.dep_0078A374: Integer; begin Result := 0; end;
function TX.dep_0078A03C(I: Integer): TA; begin Result := nil; end;
procedure TX.sub_0078A304;
var I, J: Integer;
begin
  F4.dep_0089E128;
  for I := 0 to dep_0078A374 - 1 do
    for J := 0 to dep_0078A03C(I).F8.FC - 1 do
      dep_0078A03C(I).F8.dep_0089DF30(J).F154 := I;
end;
end.
