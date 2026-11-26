unit GB008E8668;
interface
type
TY = class(TObject)
  procedure dep_00896A8C(const S: AnsiString; D: Integer);
end;
TX = class(TObject)
  F4: TObject;
  procedure sub_008E8668;
end;
function dep_008990A4(O: TObject; B: Integer): TY;
implementation
procedure TY.dep_00896A8C(const S: AnsiString; D: Integer); begin end;
function dep_008990A4(O: TObject; B: Integer): TY; begin Result := nil; end;
procedure TX.sub_008E8668;
begin
  Self := Self;
  dep_008990A4(F4, 0).dep_00896A8C('resource.form.height', -1);
end;
end.
