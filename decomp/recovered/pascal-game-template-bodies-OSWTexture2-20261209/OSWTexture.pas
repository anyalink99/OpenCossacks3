unit OSWTexture;

{ Source revision of GB004EB25C (game-template-bodies-81-20261123, 102 B, `GB004EB25C.TC004E7644.Assign`) as
  TOSWCubeMapImage.Assign in the real unit OSWTexture (the OSW fork of GLScene's GLTexture; RTTI unit name of its
  classes, e.g. TOSWColor 0x4E6D14, TOSWCubeMapImage 0x4E76FC).

  The unit's classes in their native order up to the cube map image (VMTs of the unit's RTTI region 0x4E6C54..):
  TOSWColor (VMT 0x4E6CF0), TOSWTextureImage (0x4E6F54), TOSWRefTextureImage (0x4E7028), TOSWTextureImageEditor
  (0x4E70FC), TOSWBlankImage (0x4E7164), TOSWPictureImage (0x4E7270), TOSWPersistentImage (0x4E7344), TOSWPicFileImage
  (0x4E743C), TOSWDDSImage (0x4E7548) and TOSWCubeMapImage (0x4E7690); the named enumerations, method types and
  class-of types between them take no anonymous number. Delphi 7 numbers a unit's anonymous types in declaration
  order, every class declaration takes one number before its fields: the ten classes `.1`..`.10`, then the cube map
  image's managed static array of the six face file names `.11` (tkArray 0x4E7630: 24 B, 6 strings), which its
  InitTable 0x4E76D4 names at 48. The library body's class reference links the class (a class only tested by `is`
  is not linked: Delphi 7's linker redirects the reference), so the compile emits its VMT and the array. The classes
  after the cube map image (TOSWFloatDataImage, TOSWShader, the texture enumerations, TOSWMipmapControl, TOSWTexture,
  ...) are outside this description except TOSWTexture, the texture images' owner type, declared at the end as a
  type stub.

  TOSWTextureImage (size 0x28, GLScene's TGLTextureImage, owner decision B3): FOwnerTexture 18 (the constructor
  0x4EA078 stores `AOwner as TOSWTexture` there; Invalidate 0x4EA110 sets a flag of it), FOnTextureNeeded 20
  (TTextureNeededEvent, TypeInfo 0x4E6DDC; GLScene's layout, 8-aligned). Its VMT has 17 slots (InitTable distances of
  the descendants 0x44): the update-able object's 5, then GLScene's virtual methods in their GLScene order (GetHeight
  6, GetWidth 7, SaveToFile 8 and LoadFromFile 9 (virtual in the fork: 0x4EA144 in slot 9), FriendlyName 10,
  FriendlyDescription 11 0x4EA0F8, NativeTextureTarget 12 0x4EA108 ($DE1), Invalidate 13 0x4EA110 (virtual in the
  fork: Assign calls slot 13), GetBitmap32 14, ReleaseBitmap32 15 0x4EA124) and two fork additions bound to native
  bodies as slot placeholders (owner decision V2): slot 5 0x4EA0C4 (clears its string result) and slot 16 0x4EA128
  (returns False). The abstract slots hold _AbstractError natively.
  TOSWCubeMapImage (size 0x60, GLScene's TGLCubeMapImage): FBitmap 28 and FUpdateCounter 2C (GLScene's layout; the
  bitmap is OSWGraphics' TOSWBitmap32, typed with its nearest declarable ancestor TPersistent, owner decision B2),
  FPicture 30..48 (six TPicture: the constructor 0x4EB19C creates them, published PicturePX..PictureNZ of TypeInfo
  0x4E76FC), FFileNames 48..60 (the fork's six face file names, `.11`: the constructor clears them, Assign copies
  them). The faces are indexed by GLScene's TOSWCubeMapTarget (cmtPX..cmtNZ, a one-byte enumeration). Names of fields
  without RTTI follow GLScene where it has the field (FFileNames is descriptive). All other classes are type stubs
  (owner decision Q-META6-1 A).
  Source revision v2 (CLS21, wave 14; COORDINATOR 2026-12-09): the published section of TypeInfo 0x4E76FC in its
  native order (PicturePX, PictureNX, PicturePY, PictureNY, PicturePZ, PictureNZ, index 0..5 = cmtPX..cmtNZ), read
  and written by the boundaries of the installed bodies GetPicture 0x4EB578 and SetPicture 0x4EB560 (dep_<VA>). }

interface

uses
  Classes, Graphics, OSWMisc;

type
  TOSWColor = class(TOSWUpdateAbleObject)
  end;

  TOSWTexture = class;

  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: string) of object;

  TOSWTextureImage = class(TOSWUpdateAbleObject)
  private
    FOwnerTexture: TOSWTexture;               { 18 }
    FOnTextureNeeded: TTextureNeededEvent;    { 20 }
    procedure dep_004EA0C4; virtual;          { slot 5 }
  protected
    function GetHeight: Integer; virtual; abstract;
    function GetWidth: Integer; virtual; abstract;
  public
    procedure SaveToFile(const fileName: string); virtual; abstract;
    procedure LoadFromFile(const fileName: string); virtual;
    class function FriendlyName: string; virtual; abstract;
    class function FriendlyDescription: string; virtual;
    class function NativeTextureTarget: Cardinal; virtual;
    procedure Invalidate; virtual;
    function GetBitmap32(target: Cardinal): TPersistent; virtual; abstract;
    procedure ReleaseBitmap32; virtual;
    procedure dep_004EA128; virtual;          { slot 16 }
  end;

  TOSWRefTextureImage = class(TOSWTextureImage)
  end;

  TOSWTextureImageEditor = class(TObject)
  end;

  TOSWBlankImage = class(TOSWTextureImage)
  end;

  TOSWPictureImage = class(TOSWTextureImage)
  end;

  TOSWPersistentImage = class(TOSWPictureImage)
  end;

  TOSWPicFileImage = class(TOSWPictureImage)
  end;

  TOSWDDSImage = class(TOSWTextureImage)
  end;

  TOSWCubeMapTarget = (cmtPX, cmtNX, cmtPY, cmtNY, cmtPZ, cmtNZ);

  TOSWCubeMapImage = class(TOSWTextureImage)
  private
    FBitmap: TPersistent;                                 { 28 }
    FUpdateCounter: Integer;                              { 2C }
    FPicture: array[cmtPX..cmtNZ] of TPicture;            { 30 }
    FFileNames: array[cmtPX..cmtNZ] of string;            { 48 }
    { v2: the accessors of the published section, boundaries of the installed bodies (dep_<VA>) }
    function dep_004EB578(Index: TOSWCubeMapTarget): TPicture;                  { GetPicture }
    procedure dep_004EB560(Index: TOSWCubeMapTarget; const Value: TPicture);    { SetPicture }
  public
    procedure Assign(Source: TPersistent); override;
  published
    property PicturePX: TPicture index cmtPX read dep_004EB578 write dep_004EB560;
    property PictureNX: TPicture index cmtNX read dep_004EB578 write dep_004EB560;
    property PicturePY: TPicture index cmtPY read dep_004EB578 write dep_004EB560;
    property PictureNY: TPicture index cmtNY read dep_004EB578 write dep_004EB560;
    property PicturePZ: TPicture index cmtPZ read dep_004EB578 write dep_004EB560;
    property PictureNZ: TPicture index cmtNZ read dep_004EB578 write dep_004EB560;
  end;

  TOSWTexture = class(TOSWUpdateAbleObject)
  end;

implementation

procedure TOSWTextureImage.dep_004EA0C4; begin end;
procedure TOSWTextureImage.LoadFromFile(const fileName: string); begin end;
class function TOSWTextureImage.FriendlyDescription: string; begin Result := ''; end;
class function TOSWTextureImage.NativeTextureTarget: Cardinal; begin Result := 0; end;
procedure TOSWTextureImage.Invalidate; begin end;
procedure TOSWTextureImage.ReleaseBitmap32; begin end;
procedure TOSWTextureImage.dep_004EA128; begin end;

function TOSWCubeMapImage.dep_004EB578(Index: TOSWCubeMapTarget): TPicture; begin Result := nil; end;
procedure TOSWCubeMapImage.dep_004EB560(Index: TOSWCubeMapTarget; const Value: TPicture); begin end;

// Assign
//
procedure TOSWCubeMapImage.Assign(Source: TPersistent);
var
   i : TOSWCubeMapTarget;
begin
   if Assigned(Source) then begin
      if (Source is TOSWCubeMapImage) then begin
         for i:=cmtPX to cmtNZ do begin
            FPicture[i].Assign(TOSWCubeMapImage(Source).FPicture[i]);
            FFileNames[i]:=TOSWCubeMapImage(Source).FFileNames[i];
         end;
         Invalidate;
      end else inherited;
   end else inherited;
end;

end.
