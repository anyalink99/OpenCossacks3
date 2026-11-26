unit GB00770440;
//sym TX.sub_00770440
//size 134
interface
type
TI = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: AnsiString;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$280-5] of Byte;
  F280: TL;
  function sub_00770440(S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TX.sub_00770440(S: AnsiString): TI;
var I: Integer;
begin
  for I := 0 to F280.FC - 1 do begin
    Result := F280.dep_0089DF30(I);
    if dep_0040BE30(Result.F1C, S) then Exit;
  end;
  Result := nil;
end;
end.
