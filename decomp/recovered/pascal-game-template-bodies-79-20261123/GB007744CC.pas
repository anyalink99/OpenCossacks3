unit GB007744CC;
interface
type
TItem = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  Pad1: array[0..7] of Byte;
  F44: Integer;
  constructor dep_007763F8;
end;
TItemC = class of TItem;
TX = class(TObject)
  function dep_00425A7C: Integer;
end;
TF21C = class(TObject)
  function dep_005A1F74(const S: AnsiString): TX;
end;
PArr = ^TArr;
TArr = array[0..1000] of TItem;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
  procedure dep_0089DD90(P: TItem);
end;
TV007744CC = class(TObject)
  Pad0: array[0..535] of Byte;
  F21C: TF21C;
  F220: TL;
  function dep_00774478: Integer;
  function M(S: AnsiString): TItem;
end;
var dep_007715F4: TItemC;
implementation
constructor TItem.dep_007763F8; begin end;
function TX.dep_00425A7C: Integer; begin Result := 0; end;
function TF21C.dep_005A1F74(const S: AnsiString): TX; begin Result := nil; end;
procedure TL.dep_0089DD90(P: TItem); begin end;
function TV007744CC.dep_00774478: Integer; begin Result := 0; end;
function TV007744CC.M(S: AnsiString): TItem;
var X: TX; I: Integer;
begin
  Result := nil;
  X := F21C.dep_005A1F74(S);
  if X <> nil then
  begin
    Result := dep_007715F4.dep_007763F8;
    Result.F38 := X.dep_00425A7C;
    I := dep_00774478;
    if (I >= 0) and (I < F220.FC) and (F220.F8^[I] = nil) then
    begin
      F220.F8^[I] := Result;
      Result.F44 := I;
    end
    else
    begin
      F220.dep_0089DD90(Result);
      Result.F44 := F220.FC - 1;
    end;
  end;
end;
end.
