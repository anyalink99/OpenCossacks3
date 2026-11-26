unit GB008033D4;
//SYM TX.sub_008033D4
interface
type
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Boolean;
  function sub_008033D4(P: TObject): Boolean;
end;
function dep_008967B4(P: TObject; const N: AnsiString; D: Boolean): Boolean;
implementation
function dep_008967B4(P: TObject; const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TX.sub_008033D4(P: TObject): Boolean;
begin
  Result := False;
  if P <> nil then begin
    F44 := dep_008967B4(P, 'VisibilityCulling', F44);
    Result := True;
  end;
end;
end.
