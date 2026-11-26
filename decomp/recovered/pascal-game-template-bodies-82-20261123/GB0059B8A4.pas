unit GB0059B8A4;
interface
type
TRec = record A: array[0..5] of Integer; end;
TRow = array[0..0] of TRec;
PRow = ^TRow;
TRows = array[0..0] of PRow;
PRows = ^TRows;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PRows;
  procedure dep_0059CA20(I, J: Integer; B: Boolean);
  procedure sub_0059B8A4(I, J: Integer; R: TRec);
end;
implementation
procedure TX.dep_0059CA20(I, J: Integer; B: Boolean); begin end;
procedure TX.sub_0059B8A4(I, J: Integer; R: TRec);
begin
  if (I > -1) and (I < F4) and (J > -1) and (J < F8) then begin
    F10^[I]^[J] := R;
    dep_0059CA20(I, J, True);
  end;
end;
end.
