library LoadedProbe;

uses TextureLoaded;

function SceneMaterialClass: TClass;
begin
  Result := TSceneMaterialLoadView;
end;

function MaterialClass: TClass;
begin
  Result := TMaterialLoadView;
end;

exports SceneMaterialClass, MaterialClass;

begin
end.
