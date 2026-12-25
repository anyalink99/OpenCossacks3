unit frmTileCollisionTagCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TTileCollisionTagCollectionForm.ButtonAddClick(Sender: TObject); {@0070620C}
begin
end;

procedure TTileCollisionTagCollectionForm.ButtonRemoveClick(Sender: TObject); {@00706388}
begin
end;

procedure TTileCollisionTagCollectionForm.ButtonSaveClick(Sender: TObject); {@007063EC}
begin
end;

procedure TTileCollisionTagCollectionForm.EditTagChange(Sender: TObject); {@00706404}
begin
end;

procedure TTileCollisionTagCollectionForm.ListBoxTileCollisionTagCollectionClick(Sender: TObject); {@00706468}
begin
end;

procedure TTileCollisionTagCollectionForm.ButtonSaveAsClick(Sender: TObject); {@007064CC}
begin
end;

procedure TTileCollisionTagCollectionForm.ButtonLoadClick(Sender: TObject); {@00706538}
begin
end;

procedure TTileCollisionTagCollectionForm.UpdateData; {@0070614C}
begin
end;

procedure TTileCollisionTagCollectionForm.SetTileCollisionTagCollection(Value: TXTileCollisionTagCollection); {@007061F4}
begin
end;

procedure TTileCollisionTagCollectionForm.SetTileBlockLibrary(Value: TXTileBlockLibrary); {@00706200}
begin
end;

procedure ReleaseTileCollisionTagCollectionForm; {@0070610C}
begin
end;

function TileCollisionTagCollectionForm: TTileCollisionTagCollectionForm; {@00706128}
begin
end;

end.
