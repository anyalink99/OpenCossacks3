unit GB00590D30;
interface
type
TP00590D30 = class(TObject)
  constructor Create;
end;
{$A1}
TD008707F0 = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: Integer;
  constructor dep_008707F0(A: TObject);
end;
TD008707F0C = class of TD008707F0;
TD00590310 = class(TObject)
  constructor dep_00590310;
end;
TD00590310C = class of TD00590310;
TR = class(TObject)
  procedure dep_004EF2AC(A: Integer);
end;
TQ = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TR;
  procedure dep_0059094C;
end;
TV00590D30 = class(TP00590D30)
  Pad0: array[0..$B4-$4-1] of Byte;
  FB4: TD008707F0;
  FB8: TD00590310;
  constructor Create;
  function dep_005918E4: TQ;
end;
{$A8}
var dep_008702A4: TD008707F0C;
    dep_0058F7F0: TD00590310C;
implementation
constructor TP00590D30.Create; begin end;
constructor TD008707F0.dep_008707F0(A: TObject); begin end;
constructor TD00590310.dep_00590310; begin end;
procedure TR.dep_004EF2AC(A: Integer); begin end;
procedure TQ.dep_0059094C; begin end;
function TV00590D30.dep_005918E4: TQ; begin Result := nil; end;
constructor TV00590D30.Create;
var I: Integer; O: TQ;
begin
  inherited Create;
  FB4 := dep_008702A4.dep_008707F0(nil);
  FB8 := dep_0058F7F0.dep_00590310;
  for I := 1 to 1000 do
  begin
    O := dep_005918E4;
    O.dep_0059094C;
    O.FA0.dep_004EF2AC(FB4.F38);
  end;
end;
end.
