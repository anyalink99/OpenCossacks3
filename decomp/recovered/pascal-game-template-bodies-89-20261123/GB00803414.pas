unit GB00803414;
//SYM TX.sub_00803414
interface
type
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Boolean;
  function sub_00803414(P: TObject): Boolean;
end;
procedure dep_00896E90(P: TObject; const N: AnsiString; D: Boolean);
implementation
procedure dep_00896E90(P: TObject; const N: AnsiString; D: Boolean); begin end;
function TX.sub_00803414(P: TObject): Boolean;
begin
  Result := False;
  if P <> nil then begin
    dep_00896E90(P, 'VisibilityCulling', F44);
    Result := True;
  end;
end;
end.
