unit GB00734BC0;
interface
type
TQ = class(TObject)
  procedure dep_007B529C(A: Integer);
end;
TX = class(TObject)
  procedure dep_00734250(P: TObject; var Q: TQ; var N: Integer);
  function sub_00734BC0(P: TObject): Boolean;
end;
function dep_005B4180(P: TObject): SmallInt;
implementation
procedure TQ.dep_007B529C(A: Integer); begin end;
procedure TX.dep_00734250(P: TObject; var Q: TQ; var N: Integer); begin end;
function dep_005B4180(P: TObject): SmallInt; begin Result := 0; end;
function TX.sub_00734BC0(P: TObject): Boolean;
var Q: TQ; N: Integer;
begin
  Result := False;
  dep_00734250(P, Q, N);
  if Q <> nil then begin
    Q.dep_007B529C(dep_005B4180(P));
    Result := True;
  end;
end;
end.
