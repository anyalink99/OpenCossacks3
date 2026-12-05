unit XFOWRender;

{ Classes of the native unit XFOWRender declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), third batch: data classes whose fields only the installed code of
  their unit touches; names from the XML attribute literals that code uses with each field, else descriptive after
  its role (declarations.json: name_evidence); undeclared class types as their nearest declarable ancestor (B2, the
  real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

type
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

implementation

end.
