unit frmTileCollisionTagCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XTile,
  XCollisionTags;

type
  TTileCollisionTagCollectionForm = class(TForm)
    ListBoxTileBlockLibrary: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ListBoxTileCollisionTagCollection: TListBox;
    EditTag: TEdit;
    UpDownTag: TUpDown;
    LabelTag: TLabel;
    ButtonSave: TButton;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
    ButtonSaveAs: TButton;
    ButtonLoad: TButton;
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure EditTagChange(Sender: TObject);
    procedure ListBoxTileCollisionTagCollectionClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
  private
    FTileCollisionTagCollection: TXTileCollisionTagCollection;
    FTileBlockLibrary: TXTileBlockLibrary;
  public
    procedure UpdateData;
    procedure SetTileCollisionTagCollection(Value: TXTileCollisionTagCollection);
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary);
    property TileCollisionTagCollection: TXTileCollisionTagCollection read FTileCollisionTagCollection write SetTileCollisionTagCollection;
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write SetTileBlockLibrary;
  end;

procedure ReleaseTileCollisionTagCollectionForm;
function TileCollisionTagCollectionForm: TTileCollisionTagCollectionForm;

implementation

{$R *.dfm}

var
  vTileCollisionTagCollectionForm: TTileCollisionTagCollectionForm;

procedure ReleaseTileCollisionTagCollectionForm;
begin
  if vTileCollisionTagCollectionForm <> nil then
  begin
    vTileCollisionTagCollectionForm.Free;
    vTileCollisionTagCollectionForm := nil;
  end;
end;

function TileCollisionTagCollectionForm: TTileCollisionTagCollectionForm;
begin
  if vTileCollisionTagCollectionForm = nil then
    vTileCollisionTagCollectionForm := TTileCollisionTagCollectionForm.Create(nil);
  Result := vTileCollisionTagCollectionForm;
end;

procedure TTileCollisionTagCollectionForm.UpdateData;
var
  I: Integer;
begin
  if FTileBlockLibrary <> nil then
  begin
    ListBoxTileBlockLibrary.Clear;
    for I := 0 to FTileBlockLibrary.Count - 1 do
      ListBoxTileBlockLibrary.Items.Add(FTileBlockLibrary.GetTileBlock(I).TileBlockName);
  end;
  if FTileCollisionTagCollection <> nil then
  begin
    ListBoxTileCollisionTagCollection.Clear;
    for I := 0 to FTileCollisionTagCollection.Count - 1 do
      ListBoxTileCollisionTagCollection.Items.Add(FTileCollisionTagCollection.GetTileCollisionTag(I).TileBlock);
  end;
end;

procedure TTileCollisionTagCollectionForm.SetTileCollisionTagCollection(Value: TXTileCollisionTagCollection);
begin
  FTileCollisionTagCollection := Value;
  UpdateData;
end;

procedure TTileCollisionTagCollectionForm.SetTileBlockLibrary(Value: TXTileBlockLibrary);
begin
  FTileBlockLibrary := Value;
  UpdateData;
end;

procedure TTileCollisionTagCollectionForm.ButtonAddClick(Sender: TObject);
var
  I, J: Integer;
  Found: Boolean;
begin
  if FTileCollisionTagCollection <> nil then
    for I := 0 to ListBoxTileBlockLibrary.Count - 1 do
      if ListBoxTileBlockLibrary.Selected[I] then
      begin
        Found := False;
        for J := 0 to ListBoxTileCollisionTagCollection.Count - 1 do
          if SameText(ListBoxTileBlockLibrary.Items[I], ListBoxTileCollisionTagCollection.Items[J]) then
          begin
            Found := True;
            Break;
          end;
        if not Found then
        begin
          FTileCollisionTagCollection.AddTileCollisionTag;
          FTileCollisionTagCollection.GetTileCollisionTag(FTileCollisionTagCollection.Count - 1).TileBlock :=
            ListBoxTileBlockLibrary.Items[I];
          FTileCollisionTagCollection.GetTileCollisionTag(FTileCollisionTagCollection.Count - 1).Tag := 100;
        end;
      end;
  UpdateData;
end;

procedure TTileCollisionTagCollectionForm.ButtonRemoveClick(Sender: TObject);
var
  I, J: Integer;
begin
  if FTileCollisionTagCollection <> nil then
  begin
    I := 0;
    J := 0;
    while I < ListBoxTileCollisionTagCollection.Count do
    begin
      if ListBoxTileCollisionTagCollection.Selected[I] then
        FTileCollisionTagCollection.Delete(J)
      else
        Inc(J);
      Inc(I);
    end;
    ListBoxTileCollisionTagCollection.DeleteSelected;
    UpdateData;
  end;
end;

procedure TTileCollisionTagCollectionForm.ButtonSaveClick(Sender: TObject);
begin
  if FTileCollisionTagCollection <> nil then
    FTileCollisionTagCollection.SaveToFile(FTileCollisionTagCollection.FileName);
end;

procedure TTileCollisionTagCollectionForm.EditTagChange(Sender: TObject);
var
  I: Integer;
begin
  if FTileCollisionTagCollection <> nil then
    for I := 0 to ListBoxTileCollisionTagCollection.Count - 1 do
      if ListBoxTileCollisionTagCollection.Selected[I] then
        FTileCollisionTagCollection.GetTileCollisionTag(I).Tag := UpDownTag.Position;
end;

procedure TTileCollisionTagCollectionForm.ListBoxTileCollisionTagCollectionClick(Sender: TObject);
begin
  if FTileCollisionTagCollection <> nil then
  begin
    EditTag.OnChange := nil;
    UpDownTag.Position := FTileCollisionTagCollection.GetTileCollisionTag(ListBoxTileCollisionTagCollection.ItemIndex).Tag;
    EditTag.OnChange := EditTagChange;
  end;
end;

procedure TTileCollisionTagCollectionForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (FTileCollisionTagCollection <> nil) and SaveDialog1.Execute then
    FTileCollisionTagCollection.SaveToFile(SaveDialog1.FileName);
end;

procedure TTileCollisionTagCollectionForm.ButtonLoadClick(Sender: TObject);
begin
  if (FTileCollisionTagCollection <> nil) and OpenDialog1.Execute then
  begin
    FTileCollisionTagCollection.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

initialization

finalization
  ReleaseTileCollisionTagCollectionForm;

end.
