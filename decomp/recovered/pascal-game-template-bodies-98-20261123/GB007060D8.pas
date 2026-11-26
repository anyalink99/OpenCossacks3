unit GB007060D8;
interface
type TSP = record X, Y: SmallInt; end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TObject;
end;
TR = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL;
end;
TM = class(TObject)
  function dep_0078F8E4(I: Integer): TR;
end;
TN = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TM;
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
  function sub_007060D8(P: TSP): TObject;
end;

implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_007C00F0(I: Integer): TObject; begin Result := nil; end;
function TM.dep_0078F8E4(I: Integer): TR; begin Result := nil; end;
function TX.sub_007060D8(P: TSP): TObject;
var R: TR;
begin
  try
    if (P.X and $8000 = $8000) and (P.Y and $8000 = $8000) then
    begin
      P.X := P.X and $7FFF;
      P.Y := P.Y and $7FFF;
      R := F4C.F60.dep_0078F8E4(P.X);
      if (R <> nil) and (P.Y >= 0) and (P.Y < R.F30.dep_00425DDC) then
        Result := R.F30.dep_007C00F0(P.Y)
      else
        Result := nil;
    end
    else
      Result := nil;
  except
    Result := nil;
  end;
end;
end.
