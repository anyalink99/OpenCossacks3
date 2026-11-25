unit GB006C48FC;
interface
type
TItem = class(TObject)
  procedure V0; virtual;
  procedure V1(Src: TItem); virtual;
end;
TD00862740 = class(TObject)
  constructor dep_00862740;
  procedure dep_00862854(const S: AnsiString);
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TItem;
end;
TD00862740C = class of TD00862740;
TW3 = class(TObject)
  Pad0: array[0..$2BB] of Byte;
  F2C0: TD00862740;
  function dep_0076B7CC: AnsiString;
end;
TW2 = class(TObject)
  function dep_00710248: TW3;
end;
TW1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW2;
end;
var dep_0086245C: TD00862740C;
function dep_00705944: TW1;
procedure sub_006C48FC;
implementation
procedure TItem.V0; begin end;
procedure TItem.V1(Src: TItem); begin end;
constructor TD00862740.dep_00862740; begin end;
procedure TD00862740.dep_00862854(const S: AnsiString); begin end;
function TD00862740.dep_00863B54: Integer; begin Result := 0; end;
function TD00862740.dep_00863AA0(I: Integer): TItem; begin Result := nil; end;
function TW3.dep_0076B7CC: AnsiString; begin Result := ''; end;
function TW2.dep_00710248: TW3; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
procedure sub_006C48FC;
var L: TD00862740; I: Integer;
begin
  L := dep_0086245C.dep_00862740;
  L.dep_00862854(dep_00705944.F4C.dep_00710248.dep_0076B7CC);
  if L.dep_00863B54 <> dep_00705944.F4C.dep_00710248.F2C0.dep_00863B54 then
    dep_00705944.F4C.dep_00710248.F2C0.dep_00862854(dep_00705944.F4C.dep_00710248.dep_0076B7CC)
  else
    for I := 0 to L.dep_00863B54 - 1 do
      dep_00705944.F4C.dep_00710248.F2C0.dep_00863AA0(I).V1(L.dep_00863AA0(I));
  L.Free;
end;
end.
