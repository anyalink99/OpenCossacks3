unit GB0080BE9C;
interface
type
TA0 = class(TObject)
  Pad0: array[0..$AC-4-1] of Byte;
  FAC: TObject;
  procedure dep_004EF2AC(P: Pointer);
end;
T10 = class(TObject)
  Pad0: array[0..$A0-4-1] of Byte;
  FA0: TA0;
  Pad1: array[0..$AC-$A4-1] of Byte;
  FAC: TObject;
end;
TItem = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: AnsiString;
  F10: T10;
end;
T1C = class(TObject)
  Pad0: array[0..$38-4-1] of Byte;
  F38: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: T1C;
  F20: TObject;
  function dep_00425C6C: TItem;
  function dep_00425DDC: Integer;
  function sub_0080BE9C: TItem;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TA0.dep_004EF2AC(P: Pointer); begin end;
function TX.dep_00425C6C: TItem; begin end;
function TX.dep_00425DDC: Integer; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_0080BE9C: TItem;
begin
  Result := dep_00425C6C;
  Result.FC := 'DefaultName' + dep_0040C758(dep_00425DDC - 1);
  if F1C <> nil then
    Result.F10.FA0.dep_004EF2AC(F1C.F38);
  if F20 <> nil then
    Result.F10.FAC := F20;
end;
end.
