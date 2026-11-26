unit GB008041BC;
interface
type
TY = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: Integer;
  PadC4: array[0..$DC1C-$C4-1] of Byte;
  FDC1C: Integer;
  FDC20: Integer;
  FDC24: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TY;
  function sub_008041BC(const Name: AnsiString): Integer;
end;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_008041BC(const Name: AnsiString): Integer;
begin
  Self := Self;
  if dep_0040BE30(Name, 'VertLimit') then begin
    Result := F14.FC0; Exit;
  end;
  if dep_0040BE30(Name, 'AnimIndOnly') then Result := F14.FDC1C
  else if dep_0040BE30(Name, 'AnimStartFrame') then Result := F14.FDC20
  else if dep_0040BE30(Name, 'AnimEndFrame') then Result := F14.FDC24
  else Result := 0;
end;
end.