unit frmAIXArgsEditor;

{ Classes of the native unit frmAIXArgsEditor declared by the seventieth class witness route
  (class-metadata-witness-70, META19, wave 14).
  The ArgsEditor form of the AIX script editor.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, Controls, Forms, StdCtrls, ExtCtrls, Grids;

type

  { Seventieth route (META19): the the object whose arguments the editor shows (published components from the
    FieldTable). }
  TAIXArgsEditor = class(TForm)
  private
    StringGrid: TStringGrid;                     { 2F8 }
    PanelControls: TPanel;                       { 2FC }
    ButtonRefresh: TButton;                      { 300 }
    ButtonWatcher: TButton;                      { 304 }
    FEditedObject: TObject;                      { 308; identifier not evidenced; role from code }
  end;

implementation

end.
