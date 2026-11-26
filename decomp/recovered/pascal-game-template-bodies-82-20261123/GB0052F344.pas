unit GB0052F344;
interface
type
TI = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  F4: TL;
  function sub_0052F344(const S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0052F344(const S: AnsiString): TI;
var I: Integer;
begin
  if S <> '' then
    for I := F4.FC - 1 downto 0 do begin
      Result := F4.dep_0089DF30(I);
      if dep_0040BE30(Result.FC, S) then Exit;
    end;
  Result := nil;
end;
end.
