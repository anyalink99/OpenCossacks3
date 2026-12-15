unit OSWTexture;

interface

uses
  Classes, Graphics, OSWMisc, OSWScene;

type
  TOSWTexture = class(TOSWUpdateAbleObject);
  TOSWShaderTexEx = class(TObject);

  TTextureNeededEvent = procedure(Sender: TObject; var TextureFileName: AnsiString) of object;
  TShaderTextureEvent = procedure(Sender: TObject; var RCI: TRenderContextInfo) of object;

  TOSWCubeMapTarget = (cmtPX, cmtNX, cmtPY, cmtNY, cmtPZ, cmtNZ);
  TOSWCubePictures = array[TOSWCubeMapTarget] of TPicture;

  TGLMagFilter = (maNearest, maLinear);
  TGLMinFilter = (miNearest, miLinear, miNearestMipmapNearest, miLinearMipmapNearest, miNearestMipmapLinear, miLinearMipmapLinear);
  TOSWTextureCompression = (tcDefault, tcNone, tcStandard, tcHighQuality, tcHighSpeed);

  TOSWTextureImage = class(TOSWUpdateAbleObject)
  public
    OwnerTexture: TOSWTexture;
    FOnTextureNeeded: TTextureNeededEvent;
  end;

  TOSWBlankImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FWidth: Integer;
    FHeight: Integer;
  end;

  TOSWPictureImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FPicture: TPicture;
    FUpdateCounter: Integer;
  end;

  TOSWPersistentImage = class(TOSWPictureImage)
  end;

  TOSWPicFileImage = class(TOSWPictureImage)
  private
    FFileName: AnsiString;
    FLoadFailed: Boolean;
  end;

  TOSWCubeMapImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FUpdateCounter: Integer;
    FPictures: TOSWCubePictures;
    FFileNames: array[TOSWCubeMapTarget] of AnsiString;
  end;

  TOSWFloatDataImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FWidth: Integer;
    FHeight: Integer;
  end;

  TOSWShaderTexExItem = class(TObject)
  public
    FOwner: TOSWShaderTexEx;
    FLibMaterialName: AnsiString;
    FLibMaterial: TOSWLibMaterial;
    TextureIndex: Integer;
    OnApply: TShaderTextureEvent;
    OnUnApply: TShaderTextureEvent;
    Tag: Integer;
    Applied: Boolean;
  end;

implementation

end.
