unit GB0072479C;
interface
type
{$A1}
TItem = class(TObject)
  F4: Integer;
  F8: Single;
end;
TCont = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_00730FE4(I: Integer): TItem;
end;
TL = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: array[Byte] of TCont;
end;
T48 = class(TObject)
  function dep_007313E8: TL;
end;
T18 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: Byte;
end;
T5C = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
end;
T188 = class(TObject)
  procedure dep_007E9F78(V: Integer);
end;
T50 = class(TObject)
  Pad0: array[0..$188-$4-1] of Byte;
  F188: T188;
end;
T10 = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: T50;
  Pad1: array[0..$5C-$54-1] of Byte;
  F5C: T5C;
end;
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: T10;
  Pad1: array[0..$48-$14-1] of Byte;
  F48: T48;
  function dep_007281BC: Single;
  procedure sub_0072479C;
end;
{$A8}
implementation
function TCont.dep_00730FE4(I: Integer): TItem; begin Result := nil; end;
function T48.dep_007313E8: TL; begin Result := nil; end;
procedure T188.dep_007E9F78(V: Integer); begin end;
function TX.dep_007281BC: Single; begin Result := 0; end;
procedure TX.sub_0072479C;
var
  Limit, Acc, Sum: Single;
  B: Byte;
  I, N: Integer;
begin
  with F48.dep_007313E8 do begin
  B := F10.F5C.F18.F18;
  N := F24[B].FC;
  if N = 0 then Exit;
  Sum := 0;
  for I := 0 to N - 1 do
    Sum := F24[B].dep_00730FE4(I).F8 + Sum;
  Limit := dep_007281BC * Sum;
  Acc := 0;
  for I := 0 to F24[B].FC - 1 do
  begin
    Acc := F24[B].dep_00730FE4(I).F8 + Acc;
    if Acc >= Limit then Break;
  end;
  if (I > -1) and (I < F24[B].FC) then
    F10.F50.F188.dep_007E9F78(F24[B].dep_00730FE4(I).F4);
  end;
end;
end.
