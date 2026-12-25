unit frmAnimationEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, XBaseActor;

type
  TFrmAnimations = class(TForm)
    MainMenuAnimations: TMainMenu;
    AnimationsFile: TMenuItem;
    AnimationsSaveAs: TMenuItem;
    OpenDialogAnimations: TOpenDialog;
    SaveDialogAnimations: TSaveDialog;
    OpenAnimations: TMenuItem;
    EditAnimationsName: TEdit;
    LabelAnimations: TLabel;
    LabelAnimationsName: TLabel;
    ListBoxAnimations: TListBox;
    EditStartFrameAnimations: TEdit;
    EditEndFrameAnimations: TEdit;
    LabelStartFrameAnimations: TLabel;
    LabelEndFrameAnimations: TLabel;
    ButtonAddAnimations: TButton;
    ButtonRemoveAnimations: TButton;
    LabelAddAnimations: TLabel;
    LabelRemoveAnimations: TLabel;
    LabelAAGroup: TLabel;
    EditAAGroup: TEdit;
    procedure AnimationsOpenClick(Sender: TObject);
    procedure EditAnimationsNameChange(Sender: TObject);
    procedure ListBoxAnimationsClick(Sender: TObject);
    procedure EditRangeFrameAnimationsChange(Sender: TObject);
    procedure ButtonAddAnimationsClick(Sender: TObject);
    procedure ButtonRemoveAnimationsClick(Sender: TObject);
    procedure AnimationsSaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditAAGroupChange(Sender: TObject);
  private
    FAnimations: TXAnimations;
    FChanged: Boolean;
    FFileName: string;
    procedure SaveAs;
    procedure Save;
    procedure RefreshAnimationsList;
    procedure AnimationDisable;
    procedure AnimationEnable;
    procedure SetAnimations(Value: TXAnimations);
  published
    property Animations: TXAnimations read FAnimations write SetAnimations;
    property Changed: Boolean read FChanged write FChanged;
    property FileName: string read FFileName write FFileName;
  end;

var
  FrmAnimations: TFrmAnimations;

function FrmAnimationsEditor: TFrmAnimations;
procedure ReleaseFrmAnimationsEditor;

implementation

procedure TFrmAnimations.AnimationsOpenClick(Sender: TObject); {@0068862C}
begin
end;

procedure TFrmAnimations.EditAnimationsNameChange(Sender: TObject); {@0068873C}
begin
end;

procedure TFrmAnimations.ListBoxAnimationsClick(Sender: TObject); {@0068884C}
begin
end;

procedure TFrmAnimations.EditRangeFrameAnimationsChange(Sender: TObject); {@00688A48}
begin
end;

procedure TFrmAnimations.ButtonAddAnimationsClick(Sender: TObject); {@00688CB0}
begin
end;

procedure TFrmAnimations.ButtonRemoveAnimationsClick(Sender: TObject); {@00688D8C}
begin
end;

procedure TFrmAnimations.AnimationsSaveAsClick(Sender: TObject); {@00688DCC}
begin
end;

procedure TFrmAnimations.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@00688E18}
begin
end;

procedure TFrmAnimations.EditAAGroupChange(Sender: TObject); {@00688B9C}
begin
end;

procedure TFrmAnimations.SaveAs; {@006882A0}
begin
end;

procedure TFrmAnimations.Save; {@00688394}
begin
end;

procedure TFrmAnimations.RefreshAnimationsList; {@006883B0}
begin
end;

procedure TFrmAnimations.AnimationDisable; {@00688454}
begin
end;

procedure TFrmAnimations.AnimationEnable; {@00688580}
begin
end;

procedure TFrmAnimations.SetAnimations(Value: TXAnimations); {@006885F0}
begin
end;

function FrmAnimationsEditor: TFrmAnimations; {@00688260}
begin
end;

procedure ReleaseFrmAnimationsEditor; {@00688284}
begin
end;

end.
