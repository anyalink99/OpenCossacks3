unit frmGameObjectsGrid;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Grids, XTypes, XGameObjectsGrid;

type
  TGameObjectsGridForm = class(TForm)
    StringGridGameObjects: TStringGrid;
    ButtonRebuild: TButton;
    ComboBoxGameObjectsGrid: TComboBox;
    Width: TLabel;
    EditWidth: TEdit;
    UpDownWidth: TUpDown;
    LabelHeight: TLabel;
    EditHeight: TEdit;
    UpDownHeight: TUpDown;
    LabelPhisicalWidth: TLabel;
    EditPhisicalWidth: TEdit;
    UpDownPhisicalWidth: TUpDown;
    LabelPhisicalHeight: TLabel;
    EditPhisicalHeight: TEdit;
    UpDownPhisicalHeight: TUpDown;
    ButtonTrim: TButton;
    LabelUsedTopRowIndex: TLabel;
    LabelUsedBottomRowIndex: TLabel;
    LabelUsedLeftColIndex: TLabel;
    LabelUsedRightColIndex: TLabel;
    LabelUsedTopRowIndexRes: TLabel;
    LabelUsedBottomRowIndexRes: TLabel;
    LabelUsedLeftColIndexRes: TLabel;
    LabelUsedRightColIndexRes: TLabel;
    ButtonHeightReflect: TButton;
    ButtonWidthReflect: TButton;
    ButtonDefragmantation: TButton;
    procedure ButtonRebuildClick(Sender: TObject);
    procedure ButtonTrimClick(Sender: TObject);
    procedure ComboBoxGameObjectsGridChange(Sender: TObject);
    procedure UpDownWidthClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownHeightClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownPhisicalWidthClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownPhisicalHeightClick(Sender: TObject; Button: TUDBtnType);
    procedure ButtonHeightReflectClick(Sender: TObject);
    procedure ButtonWidthReflectClick(Sender: TObject);
    procedure ButtonDefragmantationClick(Sender: TObject);
  private
    FGameObjectsGrid: TXGameObjectsGrid;
  public
    procedure SetGameObjectsGrid(Value: TXGameObjectsGrid);
    procedure UpdateData;
  end;

procedure ReleaseGameObjectsGridForm;
function GameObjectsGridForm: TGameObjectsGridForm;

implementation

{$R *.dfm}

var
  vGameObjectsGridForm: TGameObjectsGridForm;

procedure ReleaseGameObjectsGridForm;
begin
  if vGameObjectsGridForm <> nil then
  begin
    vGameObjectsGridForm.Free;
    vGameObjectsGridForm := nil;
  end;
end;

function GameObjectsGridForm: TGameObjectsGridForm;
begin
  if vGameObjectsGridForm = nil then
    vGameObjectsGridForm := TGameObjectsGridForm.Create(nil);
  Result := vGameObjectsGridForm;
end;

procedure TGameObjectsGridForm.SetGameObjectsGrid(Value: TXGameObjectsGrid);
begin
  FGameObjectsGrid := Value;
  UpdateData;
end;

procedure TGameObjectsGridForm.UpdateData;
begin
  if FGameObjectsGrid <> nil then
  begin
    case FGameObjectsGrid.GridFormat of
      gfNone: ComboBoxGameObjectsGrid.ItemIndex := 0;
      gfWedge: ComboBoxGameObjectsGrid.ItemIndex := 1;
      gfLine: ComboBoxGameObjectsGrid.ItemIndex := 2;
      gfChess: ComboBoxGameObjectsGrid.ItemIndex := 3;
      gfStatic: ComboBoxGameObjectsGrid.ItemIndex := 4;
    end;
    UpDownWidth.OnClick := nil;
    UpDownWidth.OnClick := UpDownWidthClick;
    UpDownHeight.OnClick := nil;
    UpDownHeight.OnClick := UpDownHeightClick;
    UpDownPhisicalWidth.OnClick := nil;
    UpDownPhisicalWidth.Position := FGameObjectsGrid.Width;
    UpDownPhisicalWidth.OnClick := UpDownPhisicalWidthClick;
    UpDownPhisicalHeight.OnClick := nil;
    UpDownPhisicalHeight.Position := FGameObjectsGrid.Height;
    UpDownPhisicalHeight.OnClick := UpDownPhisicalHeightClick;
    StringGridGameObjects.RowCount := FGameObjectsGrid.Height;
    StringGridGameObjects.ColCount := FGameObjectsGrid.Width;
    LabelUsedTopRowIndexRes.Caption := IntToStr(FGameObjectsGrid.MinY);
    LabelUsedBottomRowIndexRes.Caption := IntToStr(FGameObjectsGrid.MaxY);
    LabelUsedLeftColIndexRes.Caption := IntToStr(FGameObjectsGrid.MinX);
    LabelUsedRightColIndexRes.Caption := IntToStr(FGameObjectsGrid.MaxX);
  end;
end;

procedure TGameObjectsGridForm.UpDownWidthClick(Sender: TObject; Button: TUDBtnType);
begin
  if FGameObjectsGrid <> nil then
    UpdateData;
end;

procedure TGameObjectsGridForm.UpDownHeightClick(Sender: TObject; Button: TUDBtnType);
begin
  if FGameObjectsGrid <> nil then
    UpdateData;
end;

procedure TGameObjectsGridForm.UpDownPhisicalWidthClick(Sender: TObject; Button: TUDBtnType);
begin
  if FGameObjectsGrid <> nil then
  begin
    FGameObjectsGrid.SetGridColsChanged(UpDownPhisicalWidth.Position);
    UpdateData;
  end;
end;

procedure TGameObjectsGridForm.UpDownPhisicalHeightClick(Sender: TObject; Button: TUDBtnType);
begin
  if FGameObjectsGrid <> nil then
    UpdateData;
end;

procedure TGameObjectsGridForm.ButtonRebuildClick(Sender: TObject);
begin
  if FGameObjectsGrid <> nil then
  begin
    FGameObjectsGrid.Rebuild;
    UpdateData;
  end;
end;

procedure TGameObjectsGridForm.ButtonTrimClick(Sender: TObject);
begin
  if FGameObjectsGrid <> nil then
    UpdateData;
end;

procedure TGameObjectsGridForm.ComboBoxGameObjectsGridChange(Sender: TObject);
begin
  if FGameObjectsGrid <> nil then
  begin
    case ComboBoxGameObjectsGrid.ItemIndex of
      0: FGameObjectsGrid.GridFormat := gfNone;
      1: FGameObjectsGrid.GridFormat := gfWedge;
      2: FGameObjectsGrid.GridFormat := gfLine;
      3: FGameObjectsGrid.GridFormat := gfChess;
      4: FGameObjectsGrid.GridFormat := gfStatic;
    end;
    UpdateData;
  end;
end;

procedure TGameObjectsGridForm.ButtonHeightReflectClick(Sender: TObject);
begin
  if FGameObjectsGrid <> nil then
  begin
    FGameObjectsGrid.HeightReflect;
    UpdateData;
  end;
end;

procedure TGameObjectsGridForm.ButtonWidthReflectClick(Sender: TObject);
begin
  if FGameObjectsGrid <> nil then
  begin
    FGameObjectsGrid.WidthReflect;
    UpdateData;
  end;
end;

procedure TGameObjectsGridForm.ButtonDefragmantationClick(Sender: TObject);
begin
  if FGameObjectsGrid <> nil then
  begin
    FGameObjectsGrid.Defragmentation;
    UpdateData;
  end;
end;

initialization

finalization
  ReleaseGameObjectsGridForm;

end.
