unit OSWBitmapFont;

{ Classes of the native unit OSWBitmapFont declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18): data classes whose fields only the installed code of their unit (or
  of the class that owns them) touches; names from the property / XML attribute literals that code uses with each
  field, else descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest
  declarable ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses Windows, Classes, OSWMisc, OSWPersistentClasses, OSWTexture;

type
  TOSWCustomBitmapFont = class;

  TFontFamily = class(TObject)
  private
    FFont: TOSWCustomBitmapFont;                 { 04 }
    FMembers: TPersistentObjectList;             { 08 }
  end;

  TFontFamilyMember = class(TObject)
  private
    FFontName: string;                           { 04 }
    FStyleName: string;                          { 08 }
    FFont: TOSWCustomBitmapFont;                 { 0C }
  end;

  { Sixty-fifth route (class-metadata-witness-65, ANON17): the character record of the bitmap font. Members after the
    XML attributes that the XFont loader 0x5A4270 reads into it (Width +$00, Rect +$04, PixelW +$14, PixelH +$18,
    OffsX +$1C, OffsY +$20); the game script functions Get/SetGUIFontCharWidth and Get/SetGUIFontCharOffsetX read and
    write Width / OffsX. }
  TOSWCharInfo = record
    Width: Integer;
    Rect: TRect;
    PixelW: Integer;
    PixelH: Integer;
    OffsX: Integer;
    OffsY: Integer;
  end;
  TOSWCharInfoArray = array of TOSWCharInfo;

  { Sixty-fifth route: the bitmap font. Field names after the XML attributes / elements of the XFont loader
    0x5A4270 (Material, HSpace, VSpace, MaxChar, CharHeight, Family); FUsers and FCharInfos are descriptive;
    FUnknown50 (role not evidenced). declarations.json cites the native accesses. }
  TOSWCustomBitmapFont = class(TOSWUpdateAbleComponent)
  private
    FMaterial: TOSWMaterial;                     { 30 }
    FHSpace: Integer;                            { 34 }
    FVSpace: Integer;                            { 38 }
    FUsers: TList;                               { 3C identifier not evidenced; role from code }
    FCharInfos: TOSWCharInfoArray;               { 40 identifier not evidenced; role from code }
    FMaxChar: Integer;                           { 44 }
    FCharHeight: Integer;                        { 48 }
    FFamily: TFontFamily;                        { 4C }
    FUnknown50: String;                          { 50 cleared by the constructor and copied by Assign; role not evidenced }
  end;

  TOSWBitmapFont = class(TOSWCustomBitmapFont)
  private
    procedure dep_0053CF50(Value: Integer);
    procedure dep_0053CF60(Value: Integer);
  published
    property HSpace: Integer read FHSpace write dep_0053CF50 default 1;
    property VSpace: Integer read FVSpace write dep_0053CF60 default 1;
  end;

implementation

procedure TOSWBitmapFont.dep_0053CF50(Value: Integer); begin end;
procedure TOSWBitmapFont.dep_0053CF60(Value: Integer); begin end;

end.
