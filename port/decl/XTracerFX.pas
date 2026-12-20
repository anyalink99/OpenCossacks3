unit XTracerFX;
{$I oc3.inc}

{ Classes of the native unit XTracerFX declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), seventh batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWVectorTypes, Classes, OSWScene, OSWPersistentClasses;

type
  TXTracerFXPoint = class(TObject)
  private
    FPosition: TAffineVector;                    { 04 }
    FKeyTime: Single;                            { 10 }
    FKeyIndex: Integer;                          { 14 }
    FWidthScale: Single;                         { 18 }
    FDirection: TAffineVector;                   { 1C }
    FLength: Single;                             { 28 }
    FVertex: TAffineVector;                      { 2C }
    FColor: TVector;                             { 38 }
  end;

  { Thirty-sixth route: the tracer effect renderer (descriptive names of its camera axes). }
  TXTracerFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
    FRightVector: TAffineVector;                 { A4 }
    FUpVector: TAffineVector;                    { B0 }
    FViewVector: TAffineVector;                  { BC }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TXTracerFX = class(TOSWObjectPostEffect)
  private
    Particle: TObject; { 10 }
    SceneObject: TOSWBaseSceneObject; { 14 }
    FReserved18: Cardinal; { 18 }
  end;


implementation

end.
