unit GB004B0304;
interface
type
TC004AFF8C = class(TObject)
  constructor dep_00410DD4(const Msg: string);
end;
procedure sub_004B0304;
function dep_004AFBB4: Integer;
function dep_004AFEBC(E: Integer): PChar; stdcall;
var dep_008F4C88: Boolean;
implementation
constructor TC004AFF8C.dep_00410DD4(const Msg: string); begin end;
function dep_004AFBB4: Integer; begin Result := 0; end;
function dep_004AFEBC(E: Integer): PChar; stdcall; begin Result := nil; end;
procedure sub_004B0304;
var E: Integer; W: Word;
begin
  E := dep_004AFBB4;
  if E <> 0 then begin
    W := 0;
    try
      while (dep_004AFBB4 <> 0) and (W < 6) do Inc(W);
    except
    end;
    if not dep_008F4C88 then
      raise TC004AFF8C.dep_00410DD4(dep_004AFEBC(E));
  end;
end;
end.
