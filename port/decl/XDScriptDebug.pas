unit XDScriptDebug;
{$I oc3.inc}

{ Classes of the native unit XDScriptDebug declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18): data classes whose fields only the installed code of their unit (or
  of the class that owns them) touches; names from the property / XML attribute literals that code uses with each
  field, else descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest
  declarable ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWVectorTypes;

type
  TDebugPoint = class(TObject)
  private
    FLineStart: TAffineVector;                   { 04 }
    FLineEnd: TAffineVector;                     { 10 }
    FColor: TVector;                             { 1C }
    FName: string;                               { 2C }
  end;

implementation

end.
