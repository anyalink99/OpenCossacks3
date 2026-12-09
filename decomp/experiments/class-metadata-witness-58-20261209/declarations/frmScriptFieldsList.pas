unit frmScriptFieldsList;

{ Classes of the native unit frmScriptFieldsList declared by the seventieth class witness route
  (class-metadata-witness-70, META19, wave 14).
  The script field list form.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, Controls, Forms, StdCtrls, ExtCtrls, dsBase;

type

  { Seventieth route (META19): the field selection event of TFrmScriptFields (no TypeInfo: type and parameter names
    descriptive, not evidenced; two String arguments from the caller 0x8A0244). }
  TScriptFieldSelectEvent = procedure(const AName, AText: String) of object;

  { Seventieth route (META19): the script field list form (published components from the FieldTable). }
  TFrmScriptFields = class(TForm)
  private
    lbAllFields: TListBox;                       { 2F8 }
    PanelEditField: TPanel;                      { 2FC }
    EditFieldsText: TEdit;                       { 300 }
    FFields: TDSBaseObjectList;                  { 304; identifier not evidenced; role from code }
    FOnFieldSelect: TScriptFieldSelectEvent;     { 308; identifier not evidenced; role from code }
  end;

implementation

end.
