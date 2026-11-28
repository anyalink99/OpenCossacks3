unit GB00846EECE;
interface
type
TGRec = record A, B, C, D: Integer; end;
TX = class(TObject)
  procedure sub_00846EEC;
end;
var
  dep_008FBD84: TObject;
procedure dep_00895358(G: TObject; A: Integer; O: TObject; B: Integer);
implementation
procedure dep_00895358(G: TObject; A: Integer; O: TObject; B: Integer); begin end;
procedure TX.sub_00846EEC;
begin
  repeat
  Self := Self;
  dep_00895358(TObject(Integer(dep_008FBD84) * 1), 7, Self, 0);
  until True;
end;
end.
