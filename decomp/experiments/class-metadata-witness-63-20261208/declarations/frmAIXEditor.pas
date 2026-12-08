unit frmAIXEditor;

{ Sixty-second route (class-metadata-witness-62, ANON17): the per-state record of the AI script editor form of the
  native unit frmAIXEditor (IDR method prefix). Its two fields are descriptive (identifier not evidenced; role from
  code): the constructor stores the state object, the add-state routine 0x8C6FA4 the TSynEdit it creates for it.
  Undeclared class types as their nearest declarable ancestor (B2, the real class in the field comment). The form
  itself and all methods are outside this description. }

interface

uses Controls;

type
  TAIXEditorState = class(TObject)
  private
    FState: TObject;                             { 04 TXBaseState; identifier not evidenced; role from code }
    FEditor: TCustomControl;                     { 08 TSynEdit; identifier not evidenced; role from code }
  end;

implementation

end.
