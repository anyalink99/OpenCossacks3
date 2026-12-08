unit XDScriptEditor;

{ Classes of the native unit XDScriptEditor declared by the seventieth class witness route
  (class-metadata-witness-70, META19, wave 14).
  The run-time built argument form of the script editor.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, Controls, Forms, StdCtrls, OSWPersistentClasses;

type

  { Seventieth route (META19): the run-time built argument form of the script editor. }
  TExecuteForm = class(TForm)
  private
    FNextTop: Integer;                           { 2F8; identifier not evidenced; role from code }
    FOkButton: TButton;                          { 2FC; identifier not evidenced; role from code }
    FCancelButton: TButton;                      { 300; identifier not evidenced; role from code }
    FControls: TPersistentObjectList;            { 304; identifier not evidenced; role from code }
    FCurrentControl: TControl;                   { 308; identifier not evidenced; role from code }
  end;

implementation

end.
