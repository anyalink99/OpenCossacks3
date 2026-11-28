unit GB0040450C;
interface
type
  TObj = class(TObject)
  public
    class function dep_0040453C: Longint;
    class function dep_00404580(Instance: Pointer): TObject;
    class function NewInstance: TObject; override;
  end;
function dep_00402E7C(Size: Integer): Pointer;
implementation
class function TObj.dep_0040453C: Longint; begin Result := 0; end;
class function TObj.dep_00404580(Instance: Pointer): TObject; begin Result := nil; end;
function dep_00402E7C(Size: Integer): Pointer; begin Result := nil; end;
class function TObj.NewInstance: TObject;
begin
  Result := dep_00404580(dep_00402E7C(dep_0040453C));
end;
end.
