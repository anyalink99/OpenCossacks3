//6509C0 37 @sub_006509C0 sub_006509C0
unit GB006509C0;
interface
type
TX = class
  function dep_00706090(P: Integer): TObject;
end;
function sub_006509C0(A, B, C, D: Integer): TObject;
implementation
function TX.dep_00706090(P: Integer): TObject; begin Result := nil; end;
function dep_00705944: TX; begin Result := nil; end;
function sub_006509C0(A, B, C, D: Integer): TObject;
  function dep_00650980(X: TObject): TObject;
  begin
    Result := X;
    if X <> nil then Result := dep_00650980(nil);
  end;
var X: TObject;
begin
  X := dep_00705944.dep_00706090(D);
  Result := nil;
  if X <> nil then Result := dep_00650980(X);
end;
end.
