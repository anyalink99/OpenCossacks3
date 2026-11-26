unit GB0062A14C;
//va=62A14C
//size=153
//sym=TX.sub_0062A14C
//keep=@TX.sub_0062A14C
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N: string; const V: string);
  procedure dep_0089713C(const N: string; V: Single);
end;
TX = class(TObject)
  F4: Integer;
  F8: string;
  FC: Single;
  function sub_0062A14C(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N: string; const V: string); begin end;
procedure TW.dep_0089713C(const N: string; V: Single); begin end;
function TX.sub_0062A14C(W: TW): Boolean;
var S: string;
begin
  Result := False;
  if W <> nil then begin
    S := ClassName;
    W.dep_008971C4('ClassName', S);
    W.dep_008971C4('Name', F8);
    W.dep_0089713C('DelayTime', FC);
    Result := True;
  end;
end;
end.
