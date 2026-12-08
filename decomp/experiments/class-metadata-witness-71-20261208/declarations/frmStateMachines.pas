unit frmStateMachines;

{ Classes of the native unit frmStateMachines declared by the seventy-first class witness route
  (class-metadata-witness-71, META19, wave 14).
  The state machine browser form of the AIX script tools.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, Controls, Forms, StdCtrls, ExtCtrls, Buttons;

type

  { Seventy-first route (META19): the state machine browser of the AIX script tools (published components from the
    FieldTable). }
  TFormStateMachines = class(TForm)
  private
    ListBoxStateMachines: TListBox;              { 2F8 }
    StaticTextStateMachines: TStaticText;        { 2FC }
    PanelEdit: TPanel;                           { 300 }
    ButtonEdit: TButton;                         { 304 }
    ButtonReloadGlobal: TButton;                 { 308 }
    ButtonWatchVars: TButton;                    { 30C }
    ButtonWatchConsts: TButton;                  { 310 }
    CheckBoxArray: TCheckBox;                    { 314 }
    CheckBoxExcludePrivate: TCheckBox;           { 318 }
    SpeedButtonStayOnTop: TSpeedButton;          { 31C }
    CheckBoxModal: TCheckBox;                    { 320 }
    CheckBoxSeparateWindow: TCheckBox;           { 324 }
    ButtonLibsrc: TButton;                       { 328 }
    FGlobalScript: Pointer;                      { 32C; identifier not evidenced; role from code }
    FStateMachines: TObject;                     { 330; identifier not evidenced; role from code }
  end;

implementation

end.
