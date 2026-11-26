unit GB00598904;
interface
type
TArr = array[0..1000] of Single;
PArr = ^TArr;
T18 = class(TObject)
  procedure dep_004AFA90(V: TObject; X: Single);
end;
T14 = class(TObject)
  procedure dep_00890D28(V: TObject);
end;
TW = class(TObject)
  Pad0: array[0..$14-4-1] of Byte;
  F14: T14;
end;
TX = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: T18;
  Pad1: array[0..$4C-$1C-1] of Byte;
  F4C: PArr;
  Pad2: array[0..3] of Byte;
  F54: Single;
  function dep_00598698: Integer;
  function dep_005994B8(I: Integer): TW;
  procedure sub_00598904(V: TObject; T: Single);
end;
implementation
procedure T18.dep_004AFA90(V: TObject; X: Single); begin end;
procedure T14.dep_00890D28(V: TObject); begin end;
function TX.dep_00598698: Integer; begin Result := 0; end;
function TX.dep_005994B8(I: Integer): TW; begin Result := nil; end;
procedure TX.sub_00598904(V: TObject; T: Single);
var A, B: Single; I: Integer;
begin
  if F54 <> 0 then
  begin
    I := 0;
    A := 0;
    B := F4C^[0];
    while B <= T do
    begin
      A := A + F4C^[I];
      Inc(I);
      B := B + F4C^[I];
    end;
    F18.dep_004AFA90(V, (I + dep_00598698) + (T - A) / (B - A));
  end
  else
    dep_005994B8(0).F14.dep_00890D28(V);
end;
end.
