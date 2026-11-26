unit GB00884AAC;
interface
type
TM = class(TObject)
  Pad: array[0..$F0-5] of Byte;
  FF0: AnsiString;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  function dep_00884BC0: TM;
  function sub_00884AAC(P: TObject): Boolean;
end;
procedure dep_008971C4(P: TObject; const N, V: AnsiString);
implementation
function TX.dep_00884BC0: TM; begin Result := nil; end;
procedure dep_008971C4(P: TObject; const N, V: AnsiString); begin end;
function TX.sub_00884AAC(P: TObject): Boolean;
var S: AnsiString;
begin
  if P <> nil then begin
    S := ClassName;
    dep_008971C4(P, 'ClassName', S);
    dep_008971C4(P, 'Name', F8);
    dep_008971C4(P, 'LibSourceName', F8);
    if dep_00884BC0 <> nil then
      dep_008971C4(P, 'LibManagerName', dep_00884BC0.FF0);
    Result := True;
  end else
    Result := False;
end;
end.
