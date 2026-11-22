library SizeProbe;

uses GLImposter, ImposterTextureSize;

function ViewClass: TClass;
begin
  Result := TImposterTextureSizeView;
end;

function CollectionClass: TClass;
begin
  Result := TGLStaticImposterBuilderCoronas;
end;

exports ViewClass, CollectionClass;

begin
end.
