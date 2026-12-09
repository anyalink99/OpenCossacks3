unit XGuiComboBox;

{ Classes of the native unit XGuiComboBox declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), fourth batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWVectorTypes;

type
  TXGuiListTab = class(TObject)
  private
    FColor: TVector;                             { 04 }
    FWidth: Integer;                             { 14 }
    FTabStyle: Byte;                             { 18 }
  end;

implementation

end.
