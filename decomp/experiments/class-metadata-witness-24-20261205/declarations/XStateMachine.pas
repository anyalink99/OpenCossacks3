unit XStateMachine;

{ Classes of the native unit XStateMachine declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), fourth batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

type
  TXArgInfo = class(TObject)
  private
    FKey: string;                                { 04 }
    FSize: Integer;                              { 08 }
    FActive: Boolean;                            { 0C }
    FTypeName: string;                           { 10 }
    FIndex: Integer;                             { 14 }
    FSaveIndex: Integer;                         { 18 }
  end;

implementation

end.
