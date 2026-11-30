unit MC00573F18a;
interface
uses Classes;
type
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TStrings;
  F28: Boolean;
  procedure dep_005741A8;
  function sub_00573F18(const S: string): Integer;
end;
implementation
procedure TX.dep_005741A8; begin end;
function TX.sub_00573F18(const S: string): Integer;
var I: Integer;
begin
  if S = '' then begin
    Result := -1;
    Exit;
  end;
  if F28 then dep_005741A8;
  I := F24.IndexOf(S);
  if I < 0 then Result := -1
  else Result := Integer(F24.Objects[I]);
end;
end.
