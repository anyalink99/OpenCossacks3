unit GB004F090C;
interface
type
TX = class;
TM = class(TObject)
  procedure dep_004F0534(O: TX);
end;
TL = class(TObject)
  function dep_004F0D48(const S: AnsiString): TM;
end;
TX = class(TObject)
  F4: TL;
  Pad0: array[0..$68-9] of Byte;
  F68: AnsiString;
  Pad1: array[0..$74-$6C-1] of Byte;
  F74: TM;
  function GetLibMaterial2: TM;
end;
var dep_008FC6B8: ^Boolean;
implementation
procedure TM.dep_004F0534(O: TX); begin end;
function TL.dep_004F0D48(const S: AnsiString): TM; begin Result := nil; end;
function TX.GetLibMaterial2: TM;
begin
  if (F68 <> '') and dep_008FC6B8^ and (F74 = nil) then begin
    F74 := F4.dep_004F0D48(F68);
    if F74 <> nil then
      F74.dep_004F0534(Self)
    else
      F68 := '';
  end;
  Result := F74;
end;
end.
