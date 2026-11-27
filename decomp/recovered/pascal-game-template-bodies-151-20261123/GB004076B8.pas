unit GB004076B8;
interface
type
TX = class(TObject)
  FRefCount: Integer;
  class function NewInstance: TObject; override;
end;
implementation
class function TX.NewInstance: TObject;
begin
  Result := inherited NewInstance;
  TX(Result).FRefCount := 1;
end;
end.
