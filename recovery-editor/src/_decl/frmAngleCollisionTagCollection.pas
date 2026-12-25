unit frmAngleCollisionTagCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XCollisionTags;

type
  TAngleCollisionTagCollectionForm = class(TForm)
    ListBoxAngleCollisionTagCollection: TListBox;
    EditTag: TEdit;
    UpDownTag: TUpDown;
    LabelTag: TLabel;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonSave: TButton;
    EditStartAngle: TEdit;
    UpDownStartAngle: TUpDown;
    Label1: TLabel;
    EditEndAngle: TEdit;
    UpDownEndAngle: TUpDown;
    Label2: TLabel;
    ButtonLoad: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    ButtonSaveAs: TButton;
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure EditTagChange(Sender: TObject);
    procedure EditStartAngleChange(Sender: TObject);
    procedure EditEndAngleChange(Sender: TObject);
    procedure ListBoxAngleCollisionTagCollectionClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
  private
    FAngleCollisionTagCollection: TXAngleCollisionTagCollection;
  public
    procedure UpdateData;
    procedure SetAngleCollisionTagCollection(Value: TXAngleCollisionTagCollection);
    property AngleCollisionTagCollection: TXAngleCollisionTagCollection read FAngleCollisionTagCollection write SetAngleCollisionTagCollection;
  end;

procedure ReleaseAngleCollisionTagCollectionForm;
function AngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm;

implementation

procedure TAngleCollisionTagCollectionForm.ButtonAddClick(Sender: TObject); {@007035E4}
begin
end;

procedure TAngleCollisionTagCollectionForm.ButtonRemoveClick(Sender: TObject); {@00703600}
begin
end;

procedure TAngleCollisionTagCollectionForm.ButtonSaveClick(Sender: TObject); {@00703640}
begin
end;

procedure TAngleCollisionTagCollectionForm.EditTagChange(Sender: TObject); {@00703660}
begin
end;

procedure TAngleCollisionTagCollectionForm.EditStartAngleChange(Sender: TObject); {@007036B8}
begin
end;

procedure TAngleCollisionTagCollectionForm.EditEndAngleChange(Sender: TObject); {@00703718}
begin
end;

procedure TAngleCollisionTagCollectionForm.ListBoxAngleCollisionTagCollectionClick(Sender: TObject); {@00703778}
begin
end;

procedure TAngleCollisionTagCollectionForm.ButtonLoadClick(Sender: TObject); {@007038A4}
begin
end;

procedure TAngleCollisionTagCollectionForm.ButtonSaveAsClick(Sender: TObject); {@00703918}
begin
end;

procedure TAngleCollisionTagCollectionForm.UpdateData; {@00703410}
begin
end;

procedure TAngleCollisionTagCollectionForm.SetAngleCollisionTagCollection(Value: TXAngleCollisionTagCollection); {@007035D8}
begin
end;

procedure ReleaseAngleCollisionTagCollectionForm; {@007033D0}
begin
end;

function AngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm; {@007033EC}
begin
end;

end.
