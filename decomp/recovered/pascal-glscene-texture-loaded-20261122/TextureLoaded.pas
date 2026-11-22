unit TextureLoaded;

interface

uses GLMisc, GLScene, GLTexture;

type
  TTextureExLoadAccess = class(TGLTextureEx);

  { Borrowed views of live native objects. Their constructors and destructors
    own the fields. These routines only forward load notifications. }
  TMaterialLoadView = class(TGLUpdateAbleObject)
  private
    FBeforeTextureEx: array[0..27] of Byte;
    FTextureEx: TTextureExLoadAccess;
    FAfterTextureEx: array[0..19] of Byte;
  public
    procedure Loaded;
  end;

  TSceneMaterialLoadView = class(TGLBaseSceneObject)
  private
    FBeforeMaterial: array[0..15] of Byte;
    FMaterial: TMaterialLoadView;
    FAfterMaterial: array[0..3] of Byte;
  public
    procedure Loaded; override;
  end;

implementation

procedure TMaterialLoadView.Loaded;
begin
   if Assigned(FTextureEx) then
      FTextureEx.Loaded;
end;

procedure TSceneMaterialLoadView.Loaded;
begin
   inherited;
   FMaterial.Loaded;
end;

end.
