unit OSWTexture;

{ Classes of the native unit OSWTexture (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWMisc, OSWState, OSWVectorTypes, OSWPersistentClasses;

type
  { Twenty-fourth route (class-metadata-witness-24, META17), first batch: The texture image editor base class of the
    native unit OSWTexture (GLScene's TGLTextureImageEditor of GLTexture), the parent of the three editors of the
    unit OSWTextureImageEditors; no own fields. }
  TOSWTextureImageEditor = class(TObject);

  { Twenty-first route (class-metadata-witness-21, META15), eighth batch: Classes of detached-TypeInfo units whose
    fields the record's published field accessors name, and the fields their installed code evidences
    (declarations.json: name_evidence). }
  TOSWMipmapControl = class(TObject)
  private
    FOwner: TOSWUpdateAbleObject;                { 04 TOSWTexture }
    FBaseLevel: Integer;                         { 08 }
    FMaxLevel: Integer;                          { 0C }
    FMinLOD: Single;                             { 10 }
    FMaxLOD: Single;                             { 14 }
  end;
  TOSWLibMaterials = class(TOwnedCollection);

type
  { Fifth route (class-metadata-witness-5): own fields evidenced by RTTI field readers and installed code
    (declarations.json); names of the GLScene ancestor (TGLColor) with the same fields at the same offsets.
    Published Red, Green, Blue, Alpha read the elements of FColor and write through the installed indexed setter
    0x4E9A9C; AsString reads through the installed getter 0x4E9C10 (dep_<VA> boundaries). }
  TOSWColor = class(TOSWUpdateAbleObject)
  private
    FColor: TVector;
    FPDefaultColor: PVector;
    procedure dep_004E9A9C(Index: Integer; Value: Single);
    function dep_004E9C10: String;
  published
    property Red: Single index 0 read FColor[0] write dep_004E9A9C stored False;
    property Green: Single index 1 read FColor[1] write dep_004E9A9C stored False;
    property Blue: Single index 2 read FColor[2] write dep_004E9A9C stored False;
    property Alpha: Single index 3 read FColor[3] write dep_004E9A9C stored False;
    property AsString: String read dep_004E9C10;
  end;

  { TCollection descendant with its own owner field, evidenced by the installed GetOwner override (dynamic). }
  TOSWTextureEx = class(TCollection)
  private
    FOwner: TPersistent;
  end;

type
  TShininess = 0..128;

  TOSWFaceProperties = class(TOSWUpdateAbleObject)
  private
    FAmbient: TOSWColor;
    FDiffuse: TOSWColor;
    FSpecular: TOSWColor;
    FEmission: TOSWColor;
    FPolygonMode: TPolygonMode;
    FShininess: TShininess;
    procedure dep_004EA008(Value: TOSWColor);
    procedure dep_004EA01C(Value: TOSWColor);
    procedure dep_004EA030(Value: TOSWColor);
    procedure dep_004EA044(Value: TOSWColor);
    procedure dep_004EA058(Value: TPolygonMode);
    procedure dep_004EA064(Value: TShininess);
  published
    property Ambient: TOSWColor read FAmbient write dep_004EA008;
    property Diffuse: TOSWColor read FDiffuse write dep_004EA01C;
    property Emission: TOSWColor read FEmission write dep_004EA030;
    property Shininess: TShininess read FShininess write dep_004EA064 default 1;
    property PolygonMode: TPolygonMode read FPolygonMode write dep_004EA058 default pmFill;
    property Specular: TOSWColor read FSpecular write dep_004EA044;
  end;

  { Eighth route (class-metadata-witness-8): IDR method prefix OSWTexture; own fields from the installed
    constructor. }
  TOSWShaderTexEx = class(TObject)
  private
    FItems: TPersistentObjectList;
    FIndex: Integer;
  end;

  { Thirtieth route (META18): the blending mode of GLScene's materials, from its native TypeInfo 0x4E87CC
    (EnumUnitName OSWTexture); the type of TXWaterItem.FBlendingMode (XWater) }
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);

implementation

procedure TOSWColor.dep_004E9A9C(Index: Integer; Value: Single); begin end;
function TOSWColor.dep_004E9C10: String; begin end;

procedure TOSWFaceProperties.dep_004EA008(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA01C(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA030(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA044(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA058(Value: TPolygonMode); begin end;
procedure TOSWFaceProperties.dep_004EA064(Value: TShininess); begin end;

end.
