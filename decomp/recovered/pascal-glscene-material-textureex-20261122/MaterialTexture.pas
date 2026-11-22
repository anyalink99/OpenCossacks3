unit MaterialTexture;

interface

uses GLMisc, GLTexture;

type
  { Borrowed view of a live native material. The native material owns
    FTextureEx and controls the lifetime of the view's receiver. }
  TMaterialTextureView = class(TGLUpdateAbleObject)
  private
    FBeforeTextureEx: array[0..27] of Byte;
    FTextureEx: TGLTextureEx;
    FAfterTextureEx: array[0..19] of Byte;
    function GetTextureEx: TGLTextureEx;
    procedure SetTextureEx(const Value: TGLTextureEx);
  published
    property TextureEx: TGLTextureEx read GetTextureEx write SetTextureEx;
  end;

implementation

function TMaterialTextureView.GetTextureEx: TGLTextureEx;
begin
   if not Assigned(FTextureEx) then
      FTextureEx:=TGLTextureEx.Create(TGLMaterial(Self));
   Result:=FTextureEx;
end;

procedure TMaterialTextureView.SetTextureEx(const Value: TGLTextureEx);
begin
   if Assigned(Value) or Assigned(FTextureEx) then
      TextureEx.Assign(Value);
end;

end.
