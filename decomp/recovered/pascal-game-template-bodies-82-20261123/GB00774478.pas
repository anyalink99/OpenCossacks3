unit GB00774478;
interface
type
TPArr = array[0..0] of Pointer;
PPArr = ^TPArr;
TL = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
end;
TB = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004AA688: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$220-5] of Byte;
  F220: TL;
  F224: TB;
  function sub_00774478: Integer;
end;
implementation
function TB.dep_004AA688: Integer; begin Result := 0; end;
function TX.sub_00774478: Integer;
begin
  if F224.F8 > 0 then begin
    Result := F224.dep_004AA688;
    if (Result >= 0) and (Result < F220.FC) and (F220.F8^[Result] = nil) then Exit;
    Result := F220.FC;
    Exit;
  end;
  Result := F220.FC;
end;
end.
