unit GB0086581C;
interface
type
TXStateMachineStackItem = record
  A: AnsiString;
  B: AnsiString;
  C: Integer;
end;
TX = class(TObject)
  F4: array of TXStateMachineStackItem;
  function dep_00865328: Integer;
  procedure sub_0086581C(Index: Integer);
end;
implementation
function TX.dep_00865328: Integer; begin Result := 0; end;
procedure TX.sub_0086581C(Index: Integer);
begin
  if (Index >= 0) and (Index < dep_00865328) then begin
    for Index := Index to dep_00865328 - 2 do
    begin
      F4[Index] := F4[Index + 1];
      Self := Self; Self := Self;
    end;
    SetLength(F4, High(F4));
  end;
end;
end.
