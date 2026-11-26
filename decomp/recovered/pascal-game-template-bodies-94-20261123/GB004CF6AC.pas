unit GB004CF6AC;
//va=4CF6AC
//size=37
//sym=TX.SetSpotDirection
//keep=@TX.SetSpotDirection
interface
type
TVec = record X, Y, Z, W: Single; end;
TL = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec;
  procedure dep_00890D34(A: Integer; B: Single);
end;
TV = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TL;
  procedure SetSpotDirection(Value: TV);
end;
implementation
procedure TL.dep_00890D34(A: Integer; B: Single); begin end;
procedure TX.SetSpotDirection(Value: TV);
begin
  FA4.F1C := Value.F1C;
  FA4.dep_00890D34(3, 0);
end;
end.
