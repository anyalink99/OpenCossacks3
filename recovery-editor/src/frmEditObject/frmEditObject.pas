unit frmEditObject;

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

uses
  OSWVectorTypes, OSWGeometry, XProject, XWallConstructor, XPicked, XGameObject, XPlayer, XRace;

{$R *.dfm}

var
  vFormEditObject: TFormEditObject;

function FormEditObject: TFormEditObject;
begin
  if vFormEditObject = nil then
    vFormEditObject := TFormEditObject.Create(nil);
  Result := vFormEditObject;
end;

procedure TFormEditObject.FormShow(Sender: TObject);
var
  I: Integer;
  Name: string;
begin
  with gProject.WallConstructor do
    if (CurrentCastle <> nil) and (CastlePlayer(CurrentCastle.Name) <> nil) then
    begin
      FMainWallBlockType := CastleTypes.GetMainWallBlockByName(FMainWallBlock.Name);
      FCurrentRaceName := CastlePlayer(CurrentCastle.Name).Race.Name;
      ListBoxObjectVariations.Clear;
      ListBoxSelectedVariation.Clear;
      for I := 0 to FMainWallBlockType.BlockVariations.Count - 1 do
      begin
        Name := FMainWallBlockType.BlockVariations.BlockVariation[I].Name;
        ListBoxObjectVariations.AddItem(Name, nil);
        if FMainWallBlock.CurrentVariation.Name = Name then
          ListBoxObjectVariations.Selected[I] := True;
      end;
      ListBoxObjectVariations.ItemIndex := ListBoxObjectVariations.Items.IndexOf(FMainWallBlock.CurrentVariation.Name);
      ListBoxObjectVariationsClick(nil);
      EditRotateObject.Text := '';
      EditOffsetWall.Text := '';
      ButtonUpdateSelected.Enabled := True;
      ButtonUpdateAll.Enabled := True;
      ButtonFlipWall.Enabled := True;
      ButtonRotateObject.Enabled := False;
      LabelOffsetWall.Enabled := True;
      EditOffsetWall.Enabled := True;
      ButtonOffsetWall.Enabled := False;
      if FMainWallBlock.BlockType <> TXBlockType(0) then
      begin
        ButtonUpdateWall.Enabled := False;
        ButtonFlipWall.Enabled := False;
        LabelOffsetWall.Enabled := False;
        EditOffsetWall.Enabled := False;
        ButtonOffsetWall.Enabled := False;
      end
      else
      begin
        ButtonUpdateWall.Enabled := True;
        ButtonFlipWall.Enabled := True;
        EditOffsetWall.Enabled := True;
      end;
    end;
end;

procedure TFormEditObject.ButtonUpdateSelectedClick(Sender: TObject);
var
  Block, BlockType: TXMainWallBlockItem;
begin
  Block := FMainWallBlock;
  if Block <> nil then
    with gProject.WallConstructor do
    begin
      BlockType := CastleTypes.GetMainWallBlockByName(FMainWallBlock.Name);
      if (BlockType <> nil) and (ListBoxObjectVariations.ItemIndex > -1) then
        SetVariation(Block, BlockType.BlockVariations.BlockVariationByName[
          ListBoxObjectVariations.Items[ListBoxObjectVariations.ItemIndex]]);
    end;
end;

procedure TFormEditObject.ListBoxObjectVariationsClick(Sender: TObject);
var
  Variation: TXBlockVariationItem;
  BlockName: string;
  I: Integer;
begin
  ListBoxSelectedVariation.Clear;
  with ListBoxObjectVariations do
    if ItemIndex > -1 then
    begin
      BlockName := Items[ItemIndex];
      Variation := FMainWallBlockType.BlockVariations.BlockVariationByName[BlockName];
      if Variation <> nil then
        for I := 0 to Variation.IncludedWallBlocks.Count - 1 do
        begin
          BlockName := TXWallBlockItem(Variation.IncludedWallBlocks[I]).BaseName;
          ListBoxSelectedVariation.AddItem(BlockName, nil);
        end;
      ButtonUpdateSelected.Enabled := True;
    end;
end;

procedure TFormEditObject.ButtonUpdateAllClick(Sender: TObject);
var
  I: Integer;
  Block, BlockType: TXMainWallBlockItem;
  BlockName: string;
  Castle: TXCastleItem;
  Variation: TXBlockVariationItem;
begin
  if FMainWallBlock <> nil then
  begin
    Castle := FMainWallBlock.Castle;
    with ListBoxObjectVariations do
    begin
      if ItemIndex <= -1 then
        Exit;
      BlockName := Items[ItemIndex];
      for I := 0 to Castle.MainWallBlocks.Count - 1 do
        if Castle.MainWallBlocks.MainWallBlock[I].Name = FMainWallBlock.Name then
        begin
          Block := Castle.MainWallBlocks.MainWallBlock[I];
          with gProject.WallConstructor do
            BlockType := CastleTypes.GetMainWallBlockByName(Block.Name);
          Variation := BlockType.BlockVariations.BlockVariationByName[BlockName];
          gProject.WallConstructor.SetVariation(Block, Variation);
        end;
    end;
  end;
end;

procedure TFormEditObject.ButtonFlipSelectedClick(Sender: TObject);
var
  I: Integer;
  Up: TVector;
begin
  with gProject.EditManager.PickedObjects do
    for I := 0 to CountOfPickedObjects - 1 do
      if Objects.Get(I) is TXGameObject then
      begin
        Up := TXGameObject(Objects.Get(I)).AbsoluteUp;
        ScaleVector(Up, -1);
        TXGameObject(Objects.Get(I)).AbsoluteUp := Up;
      end;
end;

procedure TFormEditObject.ButtonFlipWallClick(Sender: TObject);
begin
  gProject.WallConstructor.FlipWall(FMainWallBlock);
end;

procedure TFormEditObject.EditRotateObjectChange(Sender: TObject);
var
  Value, Code: Integer;
begin
  Val(EditRotateObject.Text, Value, Code);
  if Code = 0 then
    ButtonRotateObject.Enabled := True
  else
    ButtonRotateObject.Enabled := False;
end;

procedure TFormEditObject.ButtonRotateObjectClick(Sender: TObject);
var
  Angle: Single;
  Code: Integer;
begin
  Val(EditRotateObject.Text, Angle, Code);
  gProject.WallConstructor.RotateGameObject(
    gProject.WallConstructor.GameObjectByWallBlock[FMainWallBlock], Angle, False);
end;

procedure TFormEditObject.EditOffsetWallChange(Sender: TObject);
var
  Value: Single;
  Code: Integer;
begin
  Val(EditOffsetWall.Text, Value, Code);
  if Code = 0 then
    ButtonOffsetWall.Enabled := True
  else
    ButtonOffsetWall.Enabled := False;
end;

procedure TFormEditObject.ButtonOffsetWallClick(Sender: TObject);
var
  Offset: Single;
begin
  Offset := StrToFloat(EditOffsetWall.Text);
  gProject.WallConstructor.OffsetWall(FMainWallBlock, Offset);
end;

procedure TFormEditObject.ButtonUpdateWallClick(Sender: TObject);
var
  BlockName: string;
  Variation: TXBlockVariationItem;
begin
  with ListBoxObjectVariations do
    if ItemIndex > -1 then
      BlockName := Items[ItemIndex]
    else
      BlockName := '';
  Variation := FMainWallBlockType.BlockVariations.BlockVariationByName[BlockName];
  gProject.WallConstructor.UpdateWall(FMainWallBlock, Variation);
end;

end.
