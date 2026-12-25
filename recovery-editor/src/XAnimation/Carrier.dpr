library Carrier;

uses
  XAnimation;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXAnimationCycleItem;
    1: Result := TXAnimationCycles;
    2: Result := TXAnimationCyclesList;
    3: Result := TXAnimationsLibrary;
    4: Result := TXAnimationController;
    5: Result := @TXAnimationCycleItem.SaveItemToStruct;
    6: Result := @TXAnimationCycles.SetIsCyclesList;
    7: Result := @TXAnimationCycles.SaveToStruct;
    8: Result := @TXAnimationCycles.Swap;
    9: Result := @TXAnimationCycles.IndexOf;
    10: Result := @TXAnimationCycles.Remove;
    11: Result := @TXAnimationCycles.Delete;
    12: Result := @TXAnimationCyclesList.SaveToFile;
    13: Result := @TXAnimationCyclesList.SwapIndices;
    14: Result := @TXAnimationCyclesList.SaveToStruct;
    15: Result := @TXAnimationsLibrary.Delete;
    16: Result := @TXAnimationsLibrary.Remove;
    17: Result := @TXAnimationsLibrary.SaveToFile;
    18: TXAnimationsLibrary(nil).IndexOf(TXAnimationCyclesList(nil));
    19: TXAnimationCyclesList(nil).Delete(TXAnimationCycles(nil));
  end;
end;

exports
  Keep;

begin
end.
