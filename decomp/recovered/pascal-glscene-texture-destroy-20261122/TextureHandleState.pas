unit TextureHandleState;

interface

uses GLContext, GLMisc, GLScene, GLTexture;

type
  { Borrowed views of live native objects. Their native constructors and
    destructors own each object and its fields. }
  TTextureHandleView = class(TGLUpdateAbleObject)
  private
    FTextureHandle: TGLTextureHandle;
    FBeforeChanges: array[0..5] of Byte;
    FChanges: TGLTextureChanges;
    FBeforeRequiredMemory: array[0..48] of Byte;
    FRequiredMemorySize: Integer;
    FAfterRequiredMemory: array[0..135] of Byte;
  public
    procedure DestroyHandles;
  end;

  TMaterialHandleView = class(TGLUpdateAbleObject)
  private
    FBeforeTexture: array[0..23] of Byte;
    FTexture: TTextureHandleView;
    FAfterTexture: array[0..23] of Byte;
  public
    procedure DestroyHandles;
  end;

  TSceneMaterialHandleView = class(TGLBaseSceneObject)
  private
    FBeforeMaterial: array[0..15] of Byte;
    FMaterial: TMaterialHandleView;
    FAfterMaterial: array[0..3] of Byte;
  protected
    procedure DestroyHandle; override;
  end;

implementation

procedure TTextureHandleView.DestroyHandles;
begin
   FTextureHandle.DestroyHandle;
   FChanges:=[tcParams,tcImage];
   FRequiredMemorySize:=-1;
end;

procedure TMaterialHandleView.DestroyHandles;
begin
   if Assigned(FTexture) then
      FTexture.DestroyHandles;
end;

procedure TSceneMaterialHandleView.DestroyHandle;
begin
   inherited;
   FMaterial.DestroyHandles;
end;

end.
