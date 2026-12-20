unit OSWBitmapFont;
{$I oc3.inc}

{ Classes of the native unit OSWBitmapFont declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18): data classes whose fields only the installed code of their unit (or
  of the class that owns them) touches; names from the property / XML attribute literals that code uses with each
  field, else descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest
  declarable ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWMisc, OSWPersistentClasses;

type
  TFontFamily = class(TObject)
  private
    FFont: TOSWUpdateAbleComponent;              { 04 TOSWCustomBitmapFont }
    FMembers: TPersistentObjectList;             { 08 }
  end;

  TFontFamilyMember = class(TObject)
  private
    FFontName: string;                           { 04 }
    FStyleName: string;                          { 08 }
    FFont: TOSWUpdateAbleComponent;              { 0C TOSWCustomBitmapFont }
  end;

implementation

end.
