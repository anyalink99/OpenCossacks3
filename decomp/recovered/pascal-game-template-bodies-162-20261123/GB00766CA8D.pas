unit GB00766CA8D;
interface
type
TGRec = record A, B, C, D: Integer; end;
TX = class(TObject)
  procedure sub_00766CA8;
end;
var
  dep_008FA554: TGRec;
procedure dep_00895358(const G: TGRec; A: Integer; O: TObject; B: Integer);
implementation
procedure dep_00895358(const G: TGRec; A: Integer; O: TObject; B: Integer); begin end;
procedure TX.sub_00766CA8;
begin
  repeat
  Self := Self;
  dep_00895358(dep_008FA554, 1, Self, 0);
  until True;
end;
end.
