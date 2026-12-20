unit frmMemoEditor;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the memo editor form of the native unit frmMemoEditor (RTTI unit name). The
  published component fields are the native FieldTable's; the three event fields are evidenced by the installed
  methods: ButtonApplyClick calls FOnApply (descriptive name) with the form as Sender, SetOnEnter / SetOnExit (IDR
  method names) store FOnEnter / FOnExit. Methods, the DFM and published event handlers are outside this
  description. }

interface

uses Classes, Controls, StdCtrls, ExtCtrls, Menus, Forms;

type
  TMemoEditor = class(TForm)
    PanelControls: TPanel;
    ButtonApply: TButton;
    Memo: TMemo;
    PopupMenu: TPopupMenu;
    PopupOpenItem: TMenuItem;
    PopupSaveItem: TMenuItem;
    ButtonOpen: TButton;
    ButtonSave: TButton;
  private
    FOnApply: TNotifyEvent;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
  end;

implementation

end.
