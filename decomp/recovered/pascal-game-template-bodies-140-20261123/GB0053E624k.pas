unit GB0053E624k;
interface
type
TI = class(TObject)
  F4: Pointer;
end;
TL = class(TObject)
  Pad0: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TI;
end;
TX = class(TObject)
  F4: TL;
  function sub_0053E624(P: Pointer): Integer;
end;
implementation
function TL.dep_00424D50(I: Integer): TI; begin Result := nil; end;
function TX.sub_0053E624(P: Pointer): Integer;
var O: TI; I: Integer;
begin
  Result := -1;
  for I := 0 to F4.F8 - 1 do begin
    O := F4.dep_00424D50(I);
    if O <> nil then if O.F4 = P then begin
      Result := I;
      Exit;
    end;
  end;
end;
end.
