unit XFOWRender;
{$I oc3.inc}

{ Classes of the native unit XFOWRender declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), third batch: data classes whose fields only the installed code of
  their unit touches; names from the XML attribute literals that code uses with each field, else descriptive after
  its role (declarations.json: name_evidence); undeclared class types as their nearest declarable ancestor (B2, the
  real class in the field comment).
  Only the layout is described: the methods stay native. }

interface


uses Classes, OSWPersistentClasses, OSWScene, OSWVectorLists, OSWVectorTypes, dsBase;
type
  TLOSInfo = class;
  TFOWLerpInfo = class;

  { Twenty-fourth route (class-metadata-witness-24, META17), first batch: The line-of-sight cell TLOSInfo of
    TLOSData's grid (created by the resize routine sub_007622C4); fields evidenced by the unit's installed routines,
    the Double by one dword-pair copy into TFOWLerpInfo.FStartTime (owner decision Q-META13-4, strict form);
    descriptive names. }
  TLOSInfo = class(TObject)
  private
    FChangeTime: Double;                         { 08 }
    FSight: Integer;                             { 10 }
    FSightSource: Integer;                       { 14 }
    FAppliedSight: Integer;                      { 18 }
    FRunEnd: Integer;                            { 1C }
  end;

  TFOWLerpData = class(TObject)
  private
    FCount: Integer;                             { 04 }
    FWidth: Integer;                             { 08 }
    FHeight: Integer;                            { 0C }
    FItems: Pointer;                             { 10 }
  end;

  TFOWLerpInfo = class(TObject)
  private
    FStartTime: Double;                          { 08 }
    FValue: Single;                              { 10 }
    FStartValue: Single;                         { 14 }
    FTargetValue: Single;                        { 18 }
  end;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TOSWFOWRender = class(TOSWBaseSceneObject)
  private
    FCurrentTime: Double; { A0 }
    FField0316: Single; { A8 }
    FField0314: Single; { AC }
    FField0317: Boolean; { B0 }
    FField0311: TVector; { B4 }
    FField0145: Boolean; { C4 }
    FField0426: TObject; { C8 }
    FLerpData: TFOWLerpData; { CC }
    FVertices: TAffineVectorList; { D0 }
    FTexCoords: TBaseList; { D4 }
    FColors: TBaseVectorList; { D8 }
    FIndices: TIntegerList; { DC }
    FField1009: array[0..11] of Single; { E0 }
    FField0312: Boolean; { 110 }
    FPCFSmooth: Boolean; { 111 }
    FPCFFactor: Single; { 114 }
    FAASmooth: Boolean; { 118 }
    FAAFactor: Single; { 11C }
  end;



implementation

end.
