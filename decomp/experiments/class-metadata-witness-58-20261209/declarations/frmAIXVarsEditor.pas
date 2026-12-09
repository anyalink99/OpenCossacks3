unit frmAIXVarsEditor;

{ Classes of the native unit frmAIXVarsEditor declared by the seventieth class witness route
  (class-metadata-witness-70, META19, wave 14).
  The VarsEditor form of the AIX script editor.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, Controls, Forms, StdCtrls, ExtCtrls, Grids, Menus;

type

  { Seventieth route (META19): the the object whose variables the editor shows (published components from the
    FieldTable). }
  TAIXVarsEditor = class(TForm)
  private
    StringGrid: TStringGrid;                     { 2F8 }
    PanelControls: TPanel;                       { 2FC }
    ButtonRefresh: TButton;                      { 300 }
    ButtonApply: TButton;                        { 304 }
    PopupMenu: TPopupMenu;                       { 308 }
    RemoveAll: TMenuItem;                        { 30C }
    ButtonData: TButton;                         { 310 }
    FEditedObject: TObject;                      { 314; identifier not evidenced; role from code }
  end;

implementation

end.
