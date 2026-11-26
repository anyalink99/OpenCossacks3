unit GB005E1900;
interface
type
TItem = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  constructor dep_005E0A78(AOwner: TObject);
end;
TItemC = class of TItem;
T8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
T4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure dep_0089DF80(P: Pointer; I: TItem);
end;
TX = class(TObject)
  F4: T4;
  F8: T8;
  function sub_005E1900(P: Pointer): TItem;
end;
function dep_0040C758(V: Integer): AnsiString;
var dep_005E05F8: TItemC;
implementation
constructor TItem.dep_005E0A78(AOwner: TObject); begin end;
procedure T4.dep_0089DF80(P: Pointer; I: TItem); begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_005E1900(P: Pointer): TItem;
begin
  Result := dep_005E05F8.dep_005E0A78(Self);
  Result.F8 := 'r.' + F8.FC + '.' + dep_0040C758(F4.FC);
  F4.dep_0089DF80(P, Result);
end;
end.
