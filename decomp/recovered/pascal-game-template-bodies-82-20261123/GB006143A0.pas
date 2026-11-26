unit GB006143A0;
interface
type
TV = record X, Y, Z: Single end;
TW = class(TObject)
  procedure dep_00897600(const N: AnsiString; const V: TV; C: Integer);
  procedure dep_0089713C(const N: AnsiString; V: Single);
end;
TX = class(TObject)
  F4: TV;
  Pad: array[0..$1C-$10-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  function sub_006143A0(W: TW): Boolean;
end;
implementation
procedure TW.dep_00897600(const N: AnsiString; const V: TV; C: Integer); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
function TX.sub_006143A0(W: TW): Boolean;
begin
  Result := False;
  if W <> nil then begin
    W.dep_00897600('Position', F4, 3);
    W.dep_0089713C('Min', F1C);
    W.dep_0089713C('Max', F20);
    W.dep_0089713C('Stiffness', F24);
    Result := True;
  end;
end;
end.
