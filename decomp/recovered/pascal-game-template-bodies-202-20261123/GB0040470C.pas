unit GB0040470C;
interface
function _IsClass(Child: TObject; Parent: TClass): Boolean;
implementation
function _IsClass(Child: TObject; Parent: TClass): Boolean;
begin
  Result := (Child <> nil) and Child.InheritsFrom(Parent);
end;
end.
