unit GB007F01BC;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_008970B0(const N: AnsiString; V: Integer);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
end;
TX = class(TObject)
  Pad: array[0..$68-5] of Byte;
  F68: Byte;
  F6C: Integer;
  F70: Boolean;
  function sub_007F01BC(W: TW): Boolean;
end;
var dep_008FA610: array[Byte] of AnsiString;
implementation
procedure TW.dep_008971C4(const N, V: AnsiString); begin end;
procedure TW.dep_008970B0(const N: AnsiString; V: Integer); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
function TX.sub_007F01BC(W: TW): Boolean;
begin
  Result := False;
  if W <> nil then begin
    W.dep_008971C4('Sorting', dep_008FA610[F68]);
    W.dep_008970B0('ShaderID', F6C);
    W.dep_00896E90('VisibilityCulling', F70);
    Result := True;
  end;
end;
end.
