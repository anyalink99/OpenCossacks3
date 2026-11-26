unit GB00626788;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: TVec3;
  F1C: TVec3;
  F28: Integer; F2C: Integer; F30: Integer;
  F34: Boolean;
  F38: Single;
  function sub_00626788(P: TObject): Boolean;
end;
procedure dep_008971C4(P: TObject; const N, V: AnsiString);
procedure dep_0089713C(P: TObject; const N: AnsiString; V: Single);
procedure dep_00897600(P: TObject; const N: AnsiString; const V; C: Integer);
procedure dep_00896E90(P: TObject; const N: AnsiString; V: Boolean);
implementation
procedure dep_008971C4(P: TObject; const N, V: AnsiString); begin end;
procedure dep_0089713C(P: TObject; const N: AnsiString; V: Single); begin end;
procedure dep_00897600(P: TObject; const N: AnsiString; const V; C: Integer); begin end;
procedure dep_00896E90(P: TObject; const N: AnsiString; V: Boolean); begin end;
function TX.sub_00626788(P: TObject): Boolean;
var S: AnsiString;
begin
  Result := False;
  if P <> nil then begin
    S := ClassName;
    dep_008971C4(P, 'ClassName', S);
    dep_008971C4(P, 'Name', F8);
    dep_0089713C(P, 'Radius', FC);
    dep_00897600(P, 'MoveDir', F10, 3);
    dep_00897600(P, 'RollDir', F1C, 3);
    dep_00896E90(P, 'OverrideTLFAnimation', F34);
    dep_0089713C(P, 'angle', F38);
    Result := True;
  end;
end;
end.
