unit GC008FA508_P12_CL3;

{ XProject: the global project object and its decal manager (read through the imported-data cell 008FC414) }

interface

type
  TXDecalManager = class(TObject)
  public
    procedure dep_0080C7D0(ADecal: TObject);
  end;

  TXProject = class(TObject)
  public
    function dep_00710220: TXDecalManager;
  end;

var
  dep_008FA508: TXProject;

implementation

procedure TXDecalManager.dep_0080C7D0(ADecal: TObject);
begin
end;

function TXProject.dep_00710220: TXDecalManager;
begin
  Result := nil;
end;

end.
