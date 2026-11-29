unit GB004D1608_P9;

{ OSWScene port of GLScene's TGLSceneBuffer.CopyToTexture: copies the frame buffer
  into a texture, (re)creating its image when needed; the port also checks
  RenderingContext.IsValid, recreates mipmapped handles and swallows exceptions. }
// {SYM TOSWSceneBuffer.CopyToTexture}

interface

uses Classes, GC004D1608_P9;

type
  TGLMinFilter = (miNearest, miLinear, miNearestMipmapNearest,
    miLinearMipmapNearest, miNearestMipmapLinear, miLinearMipmapLinear);

  { OSWMisc.TOSWUpdateAbleObject (VMT 0x890110, size 0x18) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    F0C: Integer;
    FOnNotifyChange: TNotifyEvent;
  public
    constructor Create(AOwner: TPersistent); virtual; abstract;  { 0x890780 }
    procedure NotifyChange(Sender: TObject); virtual; abstract;  { 0x8907BC }
  end;

  { OSWTexture.TOSWTextureImage (VMT 0x4E6F54): virtual slots $14..$30 }
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  protected
    function dep_004EA0C4: AnsiString; virtual;
    function GetHeight: Integer; virtual; abstract;
    function GetWidth: Integer; virtual; abstract;
    function GetDepth: Integer; virtual; abstract;
  public
    procedure dep_004EA144(const FileName: AnsiString); virtual;
    class function FriendlyName: AnsiString; virtual; abstract;
    class function dep_004EA0F8: AnsiString; virtual;  { FriendlyDescription }
    class function dep_004EA108: Integer; virtual;  { NativeTextureTarget }
  end;

  { OSWTexture.TOSWTexture (VMT 0x4E7EA8, size 0xE0) }
  TOSWTexture = class(TOSWUpdateAbleObject)
  private
    FTextureHandle: TObject;
    FTextureMode: Byte;
    FTextureWrap: Byte;
    F1E: Byte;
    FTextureFormat: Byte;
    FMinFilter: TGLMinFilter;
    FMagFilter: Byte;
    FChanges: Byte;
    FDisabled: Boolean;
    FImage: TOSWTextureImage;
  protected
    function dep_004ED14C: Cardinal; virtual;  { GetHandle }
  public
    function dep_004ED0D8: Cardinal;  { AllocateHandle }
    function dep_004ED140: Boolean;  { IsHandleAllocated }
    procedure dep_004ED22C;  { DestroyHandles }
    function dep_004ED28C: Integer;  { OpenGLTextureFormat }
    property Handle: Cardinal read dep_004ED14C;
    property MinFilter: TGLMinFilter read FMinFilter;
    property Image: TOSWTextureImage read FImage;
  end;

  { _Unit100 TOSWContext (VMT 0x4BF1EC, 13 virtual slots) }
  TOSWContext = class(TObject)
  protected
    procedure V00; virtual; abstract;
    procedure V04; virtual; abstract;
    procedure V08; virtual; abstract;
    procedure V0C; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V1C; virtual; abstract;
    procedure V20; virtual; abstract;
  public
    constructor dep_004BFA64; virtual;  { Create }
    function IsValid: Boolean; virtual; abstract;
    procedure SwapBuffers; virtual; abstract;
    function RenderOutputDevice: Integer; virtual; abstract;
    procedure dep_004C0464;  { Activate }
    procedure dep_004C04C8;  { Deactivate }
  end;

  { _Unit104 TOSWStateCache (VMT 0x88ED88) }
  TOSWStateCache = class(TObject)
  public
    procedure dep_0088F8A8(const textureUnit, target, handle: Integer);  { SetGLCurrentTexture }
  end;

  { OSWScene.TOSWSceneBuffer (VMT 0x4C8BA8) }
  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  private
    FGLStates: TOSWStateCache;
    FRendering: Boolean;
    FRenderingContext: TOSWContext;
  public
    procedure CopyToTexture(aTexture: TOSWTexture; xSrc, ySrc, width, height: Integer;
      xDest, yDest: Integer; target: Integer = 0; forceCreateTexture: Boolean = False);
    property GLStates: TOSWStateCache read FGLStates;
    property RenderingContext: TOSWContext read FRenderingContext;
  end;

const
  GL_TEXTURE_2D = $0DE1;
  GL_UNSIGNED_BYTE = $1401;
  GL_RGBA = $1908;
  GL_TRUE = 1;
  GL_GENERATE_MIPMAP_SGIS = $8191;
  GL_TEXTURE_CUBE_MAP_ARB = $8513;
  GL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB = $8515;

{ opengl32/glu32 import thunks and ClearGLError (_Unit97) }
procedure dep_004AFC24(x, y, width, height: Integer; format, atype: Cardinal; pixels: Pointer); stdcall;  { glReadPixels }
procedure dep_004AFC34(target: Cardinal; level, internalformat, width, height, border: Integer;
  format, atype: Cardinal; pixels: Pointer); stdcall;  { glTexImage2D }
procedure dep_004AFC4C(target, pname: Cardinal; param: Integer); stdcall;  { glTexParameteri }
function dep_004AFF04(target: Cardinal; components, width, height: Integer; format, atype: Cardinal;
  data: Pointer): Integer; stdcall;  { gluBuild2DMipmaps }
procedure dep_004AFB44(target: Cardinal; level, xoffset, yoffset, x, y, width, height: Integer); stdcall;  { glCopyTexSubImage2D }
procedure dep_004B03B8;  { ClearGLError }

implementation

function TOSWTextureImage.dep_004EA0C4: AnsiString;
begin
  Result := '';
end;

procedure TOSWTextureImage.dep_004EA144(const FileName: AnsiString);
begin
end;

class function TOSWTextureImage.dep_004EA0F8: AnsiString;
begin
  Result := '';
end;

class function TOSWTextureImage.dep_004EA108: Integer;
begin
  Result := 0;
end;

function TOSWTexture.dep_004ED14C: Cardinal;
begin
  Result := 0;
end;

function TOSWTexture.dep_004ED0D8: Cardinal;
begin
  Result := 0;
end;

function TOSWTexture.dep_004ED140: Boolean;
begin
  Result := False;
end;

procedure TOSWTexture.dep_004ED22C;
begin
end;

function TOSWTexture.dep_004ED28C: Integer;
begin
  Result := 0;
end;

constructor TOSWContext.dep_004BFA64;
begin
end;

procedure TOSWContext.dep_004C0464;
begin
end;

procedure TOSWContext.dep_004C04C8;
begin
end;

procedure TOSWStateCache.dep_0088F8A8(const textureUnit, target, handle: Integer);
begin
end;

procedure dep_004AFC24(x, y, width, height: Integer; format, atype: Cardinal; pixels: Pointer); stdcall;
begin
end;

procedure dep_004AFC34(target: Cardinal; level, internalformat, width, height, border: Integer;
  format, atype: Cardinal; pixels: Pointer); stdcall;
begin
end;

procedure dep_004AFC4C(target, pname: Cardinal; param: Integer); stdcall;
begin
end;

function dep_004AFF04(target: Cardinal; components, width, height: Integer; format, atype: Cardinal;
  data: Pointer): Integer; stdcall;
begin
  Result := 0;
end;

procedure dep_004AFB44(target: Cardinal; level, xoffset, yoffset, x, y, width, height: Integer); stdcall;
begin
end;

procedure dep_004B03B8;
begin
end;

procedure TOSWSceneBuffer.CopyToTexture(aTexture: TOSWTexture; xSrc, ySrc, width, height: Integer;
  xDest, yDest: Integer; target: Integer = 0; forceCreateTexture: Boolean = False);
var
  handle, bindTarget: Integer;
  buf: PChar;
  createTexture: Boolean;
begin
  try
    if (RenderingContext <> nil) and RenderingContext.IsValid then
    begin
      RenderingContext.dep_004C0464;
      try
        if target <= 0 then
        begin
          target := aTexture.Image.dep_004EA108;
          bindTarget := target;
        end
        else if (target >= GL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB)
          and (target < GL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB + 6) then
          bindTarget := GL_TEXTURE_CUBE_MAP_ARB
        else
          bindTarget := target;
        createTexture := not aTexture.dep_004ED140;
        if (aTexture.MinFilter <> miNearest) and (aTexture.MinFilter <> miLinear) and not createTexture then
        begin
          aTexture.dep_004ED22C;
          createTexture := True;
        end;
        if createTexture then
          handle := aTexture.dep_004ED0D8
        else
          handle := aTexture.Handle;
        createTexture := createTexture or forceCreateTexture;
        GLStates.dep_0088F8A8(0, bindTarget, handle);
        if createTexture then
        begin
          GetMem(buf, width * height * 4);
          try
            dep_004AFC24(0, 0, width, height, GL_RGBA, GL_UNSIGNED_BYTE, buf);
            case aTexture.MinFilter of
              miNearest, miLinear:
                dep_004AFC34(target, 0, aTexture.dep_004ED28C, width, height,
                  0, GL_RGBA, GL_UNSIGNED_BYTE, buf);
            else
              if dep_00901BDA and (target = GL_TEXTURE_2D) then
              begin
                // hardware-accelerated when supported
                dep_004AFC4C(target, GL_GENERATE_MIPMAP_SGIS, GL_TRUE);
                dep_004AFC34(target, 0, aTexture.dep_004ED28C, width, height,
                  0, GL_RGBA, GL_UNSIGNED_BYTE, buf);
              end
              else
                // slower (software mode)
                dep_004AFF04(target, aTexture.dep_004ED28C, width, height,
                  GL_RGBA, GL_UNSIGNED_BYTE, buf);
            end;
          finally
            FreeMem(buf);
          end;
        end
        else
          dep_004AFB44(target, 0, xDest, yDest, xSrc, ySrc, width, height);
        dep_004B03B8;
      finally
        RenderingContext.dep_004C04C8;
      end;
    end;
  except
  end;
end;

end.
