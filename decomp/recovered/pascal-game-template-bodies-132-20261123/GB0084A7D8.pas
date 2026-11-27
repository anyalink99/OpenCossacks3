unit GB0084A7D8;
interface
type
TX = class;
TXA = array[0..1000] of TX;
PXA = ^TXA;
TPA = array[0..1000] of TX;
PPA = ^TPA;
TCell = class(TObject)
  F4: Integer;
  F8: PXA;
  FC: Integer;
  Pad0: array[$10..$1B] of Byte;
  F1C: Integer;
end;
TCA = array[0..1000] of TCell;
PCA = ^TCA;
TRA = array[0..1000] of PCA;
PRA = ^TRA;
TGrid = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: PRA;
end;
TX = class(TObject)
  F4: TGrid;
  Pad0: array[8..$13] of Byte;
  F14: Integer;
  Pad1: array[$18..$27] of Byte;
  F28: Byte;
  function sub_0084A7D8(X, Y: Integer): Boolean;
end;
implementation
function TX.sub_0084A7D8(X, Y: Integer): Boolean;
var V, I: Integer; A: PXA;
begin
  Result := False;
  if (X >= 0) and (X < F4.F4) and (Y >= 0) and (Y < F4.F8) then begin
    with F4.FC^[Y]^[X] do begin
    V := F1C;
    if V <> 1 then begin
      case F28 of
      2: if V <= F14 then Exit;
      3: if V < F14 then Exit;
      4: if V <> F14 then Exit;
      5: if V > F14 then Exit;
      6: if V >= F14 then Exit;
      7: if V = F14 then Exit;
      end;
      A := F8;
      for I := FC - 1 downto 0 do
        if PPA(A)^[I] <> Self then
          case F28 of
          2: if A^[I].F14 <= F14 then Exit;
          3: if A^[I].F14 < F14 then Exit;
          4: if A^[I].F14 <> F14 then Exit;
          5: if A^[I].F14 > F14 then Exit;
          6: if A^[I].F14 >= F14 then Exit;
          7: if A^[I].F14 = F14 then Exit;
          end;
    end;
    end;
    Result := True;
  end;
end;
end.
