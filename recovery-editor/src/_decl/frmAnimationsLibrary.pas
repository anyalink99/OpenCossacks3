unit frmAnimationsLibrary;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XAnimation;

type
  TFormAnimationsLibrary = class(TForm)
    ListBoxCycles: TListBox;
    LabelAnimationCyclesLists: TLabel;
    LabelAnimationCyclesName: TLabel;
    EditAnimationCyclesName: TEdit;
    LabelAnimationCyclesFileName: TLabel;
    EditAnimationCyclesFileName: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    MainMenu1: TMainMenu;
    MenuItemFile: TMenuItem;
    MenuItemLoad: TMenuItem;
    MeniItemSave: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonAnimationCyclesEdit: TButton;
    procedure ListBoxCyclesClick(Sender: TObject);
    procedure MenuItemLoadClick(Sender: TObject);
    procedure MeniItemSaveClick(Sender: TObject);
    procedure EditAnimationCyclesNameChange(Sender: TObject);
    procedure EditAnimationCyclesFileNameChange(Sender: TObject);
    procedure ButtonAnimationCyclesLoadClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonAnimationCyclesEditClick(Sender: TObject);
  private
    FAnimationsLib: TXAnimationsLibrary;
    function GetSelected: TXAnimationCyclesList;
  public
    destructor Destroy; override;
    procedure SetAnimationsLib(Value: TXAnimationsLibrary);
    procedure Refresh;
    property AnimationsLib: TXAnimationsLibrary read FAnimationsLib write SetAnimationsLib;
    property Selected: TXAnimationCyclesList read GetSelected;
  end;

function FormAnimationsLibrary: TFormAnimationsLibrary;

implementation

procedure TFormAnimationsLibrary.ListBoxCyclesClick(Sender: TObject); {@00732EB4}
begin
end;

procedure TFormAnimationsLibrary.MenuItemLoadClick(Sender: TObject); {@00732F6C}
begin
end;

procedure TFormAnimationsLibrary.MeniItemSaveClick(Sender: TObject); {@00733014}
begin
end;

procedure TFormAnimationsLibrary.EditAnimationCyclesNameChange(Sender: TObject); {@007330B4}
begin
end;

procedure TFormAnimationsLibrary.EditAnimationCyclesFileNameChange(Sender: TObject); {@00733158}
begin
end;

procedure TFormAnimationsLibrary.ButtonAnimationCyclesLoadClick(Sender: TObject); {@007331D4}
begin
end;

procedure TFormAnimationsLibrary.ButtonAddClick(Sender: TObject); {@00733278}
begin
end;

procedure TFormAnimationsLibrary.ButtonRemoveClick(Sender: TObject); {@00733334}
begin
end;

procedure TFormAnimationsLibrary.ButtonAnimationCyclesEditClick(Sender: TObject); {@00733490}
begin
end;

function TFormAnimationsLibrary.GetSelected: TXAnimationCyclesList; {@00733454}
begin
end;

destructor TFormAnimationsLibrary.Destroy; {@00732E74}
begin
end;

procedure TFormAnimationsLibrary.SetAnimationsLib(Value: TXAnimationsLibrary); {@00732EA8}
begin
end;

procedure TFormAnimationsLibrary.Refresh; {@00733360}
begin
end;

function FormAnimationsLibrary: TFormAnimationsLibrary; {@00732E4C}
begin
end;

end.
