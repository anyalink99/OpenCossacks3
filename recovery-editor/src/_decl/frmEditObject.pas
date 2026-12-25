unit frmEditObject;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XCastleCollection;

type
  TFormEditObject = class(TForm)
    ButtonUpdateSelected: TButton;
    ListBoxObjectVariations: TListBox;
    LabelVariations: TLabel;
    ListBoxSelectedVariation: TListBox;
    LabelVariationObjects: TLabel;
    ButtonUpdateAll: TButton;
    ButtonFlipWall: TButton;
    ButtonUpdateWall: TButton;
    EditRotateObject: TEdit;
    LabelRotateObject: TLabel;
    ButtonRotateObject: TButton;
    EditOffsetWall: TEdit;
    LabelOffsetWall: TLabel;
    ButtonOffsetWall: TButton;
    procedure FormShow(Sender: TObject);
    procedure ButtonUpdateSelectedClick(Sender: TObject);
    procedure ListBoxObjectVariationsClick(Sender: TObject);
    procedure ButtonUpdateAllClick(Sender: TObject);
    procedure ButtonFlipSelectedClick(Sender: TObject);
    procedure ButtonFlipWallClick(Sender: TObject);
    procedure EditRotateObjectChange(Sender: TObject);
    procedure ButtonRotateObjectClick(Sender: TObject);
    procedure EditOffsetWallChange(Sender: TObject);
    procedure ButtonOffsetWallClick(Sender: TObject);
    procedure ButtonUpdateWallClick(Sender: TObject);
  private
    FCurrentRaceName: string;
    FMainWallBlock: TXMainWallBlockItem;
    FMainWallBlockType: TXMainWallBlockItem;
  published
    property CurrentRaceName: string read FCurrentRaceName write FCurrentRaceName;
    property MainWallBlock: TXMainWallBlockItem read FMainWallBlock write FMainWallBlock;
    property MainWallBlockType: TXMainWallBlockItem read FMainWallBlockType write FMainWallBlockType;
  end;

function FormEditObject: TFormEditObject;

implementation

procedure TFormEditObject.FormShow(Sender: TObject); {@006FFBE8}
begin
end;

procedure TFormEditObject.ButtonUpdateSelectedClick(Sender: TObject); {@006FFE34}
begin
end;

procedure TFormEditObject.ListBoxObjectVariationsClick(Sender: TObject); {@006FFEFC}
begin
end;

procedure TFormEditObject.ButtonUpdateAllClick(Sender: TObject); {@006FFFEC}
begin
end;

procedure TFormEditObject.ButtonFlipSelectedClick(Sender: TObject); {@00700104}
begin
end;

procedure TFormEditObject.ButtonFlipWallClick(Sender: TObject); {@00700180}
begin
end;

procedure TFormEditObject.EditRotateObjectChange(Sender: TObject); {@0070019C}
begin
end;

procedure TFormEditObject.ButtonRotateObjectClick(Sender: TObject); {@00700218}
begin
end;

procedure TFormEditObject.EditOffsetWallChange(Sender: TObject); {@007002A4}
begin
end;

procedure TFormEditObject.ButtonOffsetWallClick(Sender: TObject); {@00700320}
begin
end;

procedure TFormEditObject.ButtonUpdateWallClick(Sender: TObject); {@00700394}
begin
end;

function FormEditObject: TFormEditObject; {@006FFBC4}
begin
end;

end.
