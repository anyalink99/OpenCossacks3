unit GB004EE6E0_P2;
{ SYM TOSWTextureEx.NotifyChange }
interface
uses Classes;
type
  { OSWMisc.TOSWUpdateAbleObject (VMT 0x890110, size 0x18; Create 0x890780, NotifyChange 0x8907BC) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    F0C: Integer;
    FOnNotifyChange: TNotifyEvent;
  public
    constructor Create(AOwner: TPersistent); virtual;            // 0x890780
    procedure NotifyChange(Sender: TObject); virtual;
  end;

  { OSWTexture.TOSWMaterial (VMT 0x4E8AC4, size 0x4C), the port of GLScene TGLMaterial:
    fields from Create 0x4EED98, methods in MAP order 0x4EED98..0x4EFBB8, NotifyChange override 0x4EFC90 }
  TOSWMaterial = class(TOSWUpdateAbleObject)
  private
    FFrontProperties: TOSWUpdateAbleObject;   // 18
    FBackProperties: TOSWUpdateAbleObject;    // 1C
    FBlendingMode: Byte;                      // 20
    FTexture: TOSWUpdateAbleObject;           // 24
    FLibTextureName: AnsiString;              // 28
    F2C: TObject;                             // 2C
    F30: TObject;                             // 30
    F34: TObject;                             // 34
    F38: TObject;                             // 38
    FLibMaterialName: AnsiString;             // 3C
    FMaterialOptions: Byte;                   // 40
    FFaceCulling: Byte;                       // 41
    F44: TObject;                             // 44
    F48: Boolean;                             // 48
    F49: Boolean;                             // 49
  public
    constructor Create(AOwner: TPersistent); override;
    destructor Destroy; override;
    procedure dep_004EEE8C;
    procedure dep_004EF0F0(Values: TOSWUpdateAbleObject);   // SetBackProperties
    function dep_004EF108: TOSWUpdateAbleObject;            // GetBackProperties
    procedure dep_004EF128(Values: TOSWUpdateAbleObject);   // SetFrontProperties
    procedure dep_004EF134(const Val: Byte);                // SetBlendingMode
    procedure dep_004EF140(const Val: Byte);                // SetMaterialOptions
    function dep_004EF158: TOSWUpdateAbleObject;            // GetTexture
    procedure dep_004EF184(ATexture: TOSWUpdateAbleObject); // SetTexture
    procedure dep_004EF1B0(const Val: TObject);             // SetTextureLibrary
    function dep_004EF1DC: TObject;                         // GetTextureLibrary
    procedure dep_004EF1F0(const Val: AnsiString);          // SetLibTextureName
    procedure dep_004EF24C(const Val: TObject);             // SetLibTexture
    procedure dep_004EF2A0(const Val: Byte);                // SetFaceCulling
    procedure dep_004EF2AC(const Val: TObject);             // SetMaterialLibrary
    procedure dep_004EF2C0(const Val: AnsiString);          // SetLibMaterialName
    procedure dep_004EF32C(const Val: TObject);             // SetLibMaterial
    function dep_004EF398: TObject;                         // GetTextureEx
    procedure dep_004EF3B8(const Val: TObject);             // SetTextureEx
    function dep_004EF3DC: Boolean;                         // IsStoredTextureEx
    procedure dep_004EF3FC;
    procedure dep_004EF41C;
    function dep_004EF42C: Boolean;                         // IsStoredBackProperties
    procedure dep_004EF438;
    procedure dep_004EF468;
    procedure dep_004EF554;
    procedure dep_004EF7A0;
    procedure dep_004EF810;
    procedure dep_004EFAFC;
    procedure Assign(Source: TPersistent); override;
    procedure NotifyChange(Sender: TObject); override;
  end;

  { OSWTexture.TOSWTextureEx (VMT 0x4E84C4, size 0x1C): the extra textures of a material
    (created by TOSWMaterial.GetTextureEx, call at 0x4EF3AA) }
  TOSWTextureEx = class(TCollection)
  private
    FOwner: TOSWMaterial;
  public
    procedure NotifyChange(Sender: TObject);
  end;

implementation

constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent); begin FOwner := AOwner; end;
procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject); begin end;

constructor TOSWMaterial.Create(AOwner: TPersistent); begin inherited Create(AOwner); end;
destructor TOSWMaterial.Destroy; begin inherited; end;
procedure TOSWMaterial.dep_004EEE8C; begin end;
procedure TOSWMaterial.dep_004EF0F0(Values: TOSWUpdateAbleObject); begin end;
function TOSWMaterial.dep_004EF108: TOSWUpdateAbleObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF128(Values: TOSWUpdateAbleObject); begin end;
procedure TOSWMaterial.dep_004EF134(const Val: Byte); begin end;
procedure TOSWMaterial.dep_004EF140(const Val: Byte); begin end;
function TOSWMaterial.dep_004EF158: TOSWUpdateAbleObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF184(ATexture: TOSWUpdateAbleObject); begin end;
procedure TOSWMaterial.dep_004EF1B0(const Val: TObject); begin end;
function TOSWMaterial.dep_004EF1DC: TObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF1F0(const Val: AnsiString); begin end;
procedure TOSWMaterial.dep_004EF24C(const Val: TObject); begin end;
procedure TOSWMaterial.dep_004EF2A0(const Val: Byte); begin end;
procedure TOSWMaterial.dep_004EF2AC(const Val: TObject); begin end;
procedure TOSWMaterial.dep_004EF2C0(const Val: AnsiString); begin end;
procedure TOSWMaterial.dep_004EF32C(const Val: TObject); begin end;
function TOSWMaterial.dep_004EF398: TObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF3B8(const Val: TObject); begin end;
function TOSWMaterial.dep_004EF3DC: Boolean; begin Result := False; end;
procedure TOSWMaterial.dep_004EF3FC; begin end;
procedure TOSWMaterial.dep_004EF41C; begin end;
function TOSWMaterial.dep_004EF42C: Boolean; begin Result := False; end;
procedure TOSWMaterial.dep_004EF438; begin end;
procedure TOSWMaterial.dep_004EF468; begin end;
procedure TOSWMaterial.dep_004EF554; begin end;
procedure TOSWMaterial.dep_004EF7A0; begin end;
procedure TOSWMaterial.dep_004EF810; begin end;
procedure TOSWMaterial.dep_004EFAFC; begin end;
procedure TOSWMaterial.Assign(Source: TPersistent); begin inherited; end;
procedure TOSWMaterial.NotifyChange(Sender: TObject); begin end;

procedure TOSWTextureEx.NotifyChange(Sender: TObject);
begin
  if Assigned(FOwner) then
    FOwner.NotifyChange(Sender);
end;

end.
