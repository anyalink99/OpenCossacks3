unit frmAngleCollisionTagCollection;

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

{$R *.dfm}

var
  vAngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm;

procedure ReleaseAngleCollisionTagCollectionForm;
begin
  if vAngleCollisionTagCollectionForm <> nil then
  begin
    vAngleCollisionTagCollectionForm.Free;
    vAngleCollisionTagCollectionForm := nil;
  end;
end;

function AngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm;
begin
  if vAngleCollisionTagCollectionForm = nil then
    vAngleCollisionTagCollectionForm := TAngleCollisionTagCollectionForm.Create(nil);
  Result := vAngleCollisionTagCollectionForm;
end;

procedure TAngleCollisionTagCollectionForm.UpdateData;
var
  S: string;
  I, Index: Integer;
begin
  if FAngleCollisionTagCollection <> nil then
  begin
    Index := ListBoxAngleCollisionTagCollection.ItemIndex;
    ListBoxAngleCollisionTagCollection.Clear;
    for I := 0 to FAngleCollisionTagCollection.Count - 1 do
    begin
      S := '(';
      S := S + FloatToStr(Round(FAngleCollisionTagCollection.GetAngleCollisionTag(I).StartAngle * 1000) / 1000);
      S := S + ';';
      S := S + FloatToStr(Round(FAngleCollisionTagCollection.GetAngleCollisionTag(I).EndAngle * 1000) / 1000);
      S := S + ') - ';
      S := S + IntToStr(FAngleCollisionTagCollection.GetAngleCollisionTag(I).Tag);
      ListBoxAngleCollisionTagCollection.Items.Add(S);
    end;
    ListBoxAngleCollisionTagCollection.ItemIndex := Index;
  end;
end;

procedure TAngleCollisionTagCollectionForm.SetAngleCollisionTagCollection(Value: TXAngleCollisionTagCollection);
begin
  FAngleCollisionTagCollection := Value;
  UpdateData;
end;

procedure TAngleCollisionTagCollectionForm.ButtonAddClick(Sender: TObject);
begin
  if FAngleCollisionTagCollection <> nil then
  begin
    FAngleCollisionTagCollection.AddAngleCollisionTag;
    UpdateData;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonRemoveClick(Sender: TObject);
begin
  if FAngleCollisionTagCollection <> nil then
  begin
    FAngleCollisionTagCollection.Delete(ListBoxAngleCollisionTagCollection.ItemIndex);
    ListBoxAngleCollisionTagCollection.DeleteSelected;
    UpdateData;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonSaveClick(Sender: TObject);
begin
  if FAngleCollisionTagCollection <> nil then
  begin
    FAngleCollisionTagCollection.SaveToFile(FAngleCollisionTagCollection.FileName);
    UpdateData;
  end;
end;

procedure TAngleCollisionTagCollectionForm.EditTagChange(Sender: TObject);
begin
  if FAngleCollisionTagCollection <> nil then
  begin
    if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
      FAngleCollisionTagCollection.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).Tag := UpDownTag.Position;
    UpdateData;
  end;
end;

procedure TAngleCollisionTagCollectionForm.EditStartAngleChange(Sender: TObject);
begin
  if FAngleCollisionTagCollection <> nil then
  begin
    if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
      FAngleCollisionTagCollection.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).StartAngle := UpDownStartAngle.Position;
    UpdateData;
  end;
end;

procedure TAngleCollisionTagCollectionForm.EditEndAngleChange(Sender: TObject);
begin
  if FAngleCollisionTagCollection <> nil then
  begin
    if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
      FAngleCollisionTagCollection.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).EndAngle := UpDownEndAngle.Position;
    UpdateData;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ListBoxAngleCollisionTagCollectionClick(Sender: TObject);
begin
  if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
  begin
    EditStartAngle.OnChange := nil;
    UpDownStartAngle.Position := Round(FAngleCollisionTagCollection.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).StartAngle);
    EditStartAngle.OnChange := EditStartAngleChange;
    EditEndAngle.OnChange := nil;
    UpDownEndAngle.Position := Round(FAngleCollisionTagCollection.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).EndAngle);
    EditEndAngle.OnChange := EditEndAngleChange;
    EditTag.OnChange := nil;
    UpDownTag.Position := Round(FAngleCollisionTagCollection.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).Tag);
    EditTag.OnChange := EditTagChange;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonLoadClick(Sender: TObject);
begin
  if (FAngleCollisionTagCollection <> nil) and OpenDialog1.Execute then
  begin
    FAngleCollisionTagCollection.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (FAngleCollisionTagCollection <> nil) and SaveDialog1.Execute then
    FAngleCollisionTagCollection.SaveToFile(SaveDialog1.FileName);
end;

initialization

finalization
  ReleaseAngleCollisionTagCollectionForm;

end.
