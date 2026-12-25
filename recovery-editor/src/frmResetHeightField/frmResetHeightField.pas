unit frmResetHeightField;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TResetHeightFieldDlg = class(TForm)
    CheckBoxRandom: TCheckBox;
    ButtonFill: TButton;
    EditHeight: TEdit;
    LabelHeight: TLabel;
    ButtonImportHeightMap: TButton;
    ButtonExportHeightMap: TButton;
    LabelMin: TLabel;
    EditMin: TEdit;
    LabelMax: TLabel;
    EditMax: TEdit;
    ButtonApplyMinMaxHeightMap: TButton;
    ButtonMoveHMToLeft: TButton;
    ButtonMoveHMToUp: TButton;
    EditMoveOffset: TEdit;
    ButtonMoveHMToRight: TButton;
    ButtonMoveHMToDown: TButton;
    CheckBoxRoundUpToPowerOf2: TCheckBox;
    procedure ButtonFillClick(Sender: TObject);
    procedure ButtonImportHeightMapClick(Sender: TObject);
    procedure ButtonExportHeightMapClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ButtonApplyMinMaxHeightMapClick(Sender: TObject);
    procedure ButtonMoveHMToLeftClick(Sender: TObject);
    procedure ButtonMoveHMToRightClick(Sender: TObject);
    procedure ButtonMoveHMToUpClick(Sender: TObject);
    procedure ButtonMoveHMToDownClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure GetMinMax(var MinHeight, MaxHeight: Single);
  public
    property Project: TXProject read FProject write FProject;
  end;

procedure ReleaseResetHeightFieldDlg;
function FormResetHeightFieldDlg: TResetHeightFieldDlg;

implementation

uses
  Math, XTerrain, XTerrainData, XCliff, XTerrainBorders, OSWUtils, OSWCrossPlatform, OSWGeometry;

{$R *.dfm}

var
  vResetHeightFieldDlg: TResetHeightFieldDlg;

procedure ReleaseResetHeightFieldDlg;
begin
  if vResetHeightFieldDlg <> nil then
  begin
    vResetHeightFieldDlg.Free;
    vResetHeightFieldDlg := nil;
  end;
end;

function FormResetHeightFieldDlg: TResetHeightFieldDlg;
begin
  if vResetHeightFieldDlg = nil then
    vResetHeightFieldDlg := TResetHeightFieldDlg.Create(nil);
  Result := vResetHeightFieldDlg;
end;

procedure TResetHeightFieldDlg.ButtonFillClick(Sender: TObject);
var
  I, J: Integer;
  Height: Single;
  Inf: TXCliffInf;
begin
  if CheckBoxRandom.Checked then
    FProject.Terrain.ResetRandomHeight
  else
  begin
    Height := StrToFloatDef(EditHeight.Text, 0);
    for I := 0 to FProject.Terrain.TerrainData.Width do
      for J := 0 to FProject.Terrain.TerrainData.Height do
      begin
        FProject.Terrain.TerrainData.SetHeightData(I, J, Height);
        Inf := FProject.Terrain.TerrainData.GetCliffInf(I, J);
        Inf.Changed := True;
        FProject.Terrain.TerrainData.SetCliffInf(I, J, Inf);
        FProject.Terrain.UpdateCliffProxyHeight(I, J);
      end;
  end;
  FProject.Terrain.Update;
  if FProject.Terrain.Borders <> nil then
  begin
    FProject.Terrain.Borders.NormalizeTerrainData;
    FProject.Terrain.Borders.ReInithf;
  end;
end;

procedure TResetHeightFieldDlg.ButtonImportHeightMapClick(Sender: TObject);
var
  FileName: string;
  Bitmap: TBitmap;
  I, J: Integer;
  Height, MinHeight, MaxHeight: Single;
  Inf: TXCliffInf;
  Color: TColor;
begin
  if OpenPictureDialog(FileName, 'Import from 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.LoadFromFile(FileName);
    MinHeight := StrToFloatDef(EditMin.Text, 0);
    MaxHeight := StrToFloatDef(EditMax.Text, 2);
    for I := 0 to FProject.Terrain.TerrainData.Width - 1 do
      for J := 0 to FProject.Terrain.TerrainData.Height - 1 do
        if (I < Bitmap.Width) and (J < Bitmap.Height) then
        begin
          Color := ColorToRGB(Bitmap.Canvas.Pixels[I, Bitmap.Height - 1 - J]);
          Height := (MaxHeight - MinHeight) * ((Color and $FF) / 255);
          Height := Height + MinHeight;
          FProject.Terrain.TerrainData.SetHeightData(I, J, Height);
          Inf := FProject.Terrain.TerrainData.GetCliffInf(I, J);
          Inf.Changed := True;
          FProject.Terrain.TerrainData.SetCliffInf(I, J, Inf);
          FProject.Terrain.UpdateCliffProxyHeight(I, J);
        end;
    Bitmap.Free;
    if FProject.Terrain.Borders <> nil then
    begin
      FProject.Terrain.Borders.NormalizeTerrainData;
      FProject.Terrain.Borders.ReInithf;
    end;
  end;
end;

procedure TResetHeightFieldDlg.ButtonExportHeightMapClick(Sender: TObject);
var
  Bitmap: TBitmap;
  I, J: Integer;
  ScaleX, ScaleY: Single;
  FileName: string;
  Height, MinHeight, MaxHeight: Single;
  Gray: Byte;
  Color: TColor;
begin
  if SavePictureDialog(FileName, 'Export to 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.PixelFormat := pf24bit;
    if CheckBoxRoundUpToPowerOf2.Checked then
    begin
      Bitmap.Width := RoundUpToPowerOf2(FProject.Terrain.TerrainData.Width);
      Bitmap.Height := RoundUpToPowerOf2(FProject.Terrain.TerrainData.Height);
    end
    else
    begin
      Bitmap.Width := FProject.Terrain.TerrainData.Width;
      Bitmap.Height := FProject.Terrain.TerrainData.Height;
    end;
    ScaleX := Bitmap.Width / FProject.Terrain.TerrainData.Width;
    ScaleY := Bitmap.Height / FProject.Terrain.TerrainData.Height;
    GetMinMax(MinHeight, MaxHeight);
    EditMin.Text := FloatToStr(MinHeight);
    EditMax.Text := FloatToStr(MaxHeight);
    for I := 0 to Bitmap.Width - 1 do
      for J := 0 to Bitmap.Height - 1 do
      begin
        Height := FProject.Terrain.TerrainData.GetHeightData(Round(I / ScaleX), Round(J / ScaleY)) - MinHeight;
        Gray := Round(Height / (MaxHeight - MinHeight) * 255);
        Color := RGB(Gray, Gray, Gray);
        Bitmap.Canvas.Pixels[I, Bitmap.Height - 1 - J] := Color;
      end;
    Bitmap.SaveToFile(FileName);
    Bitmap.Free;
  end;
end;

procedure TResetHeightFieldDlg.GetMinMax(var MinHeight, MaxHeight: Single);
var
  I, J: Integer;
begin
  MinHeight := MaxSingle;
  MaxHeight := -MaxSingle;
  for I := 0 to FProject.Terrain.TerrainData.Width - 1 do
    for J := 0 to FProject.Terrain.TerrainData.Height - 1 do
    begin
      if FProject.Terrain.TerrainData.GetHeightData(I, J) < MinHeight then
        MinHeight := FProject.Terrain.TerrainData.GetHeightData(I, J);
      if FProject.Terrain.TerrainData.GetHeightData(I, J) > MaxHeight then
        MaxHeight := FProject.Terrain.TerrainData.GetHeightData(I, J);
    end;
end;

procedure TResetHeightFieldDlg.FormShow(Sender: TObject);
var
  MinHeight, MaxHeight: Single;
begin
  if FProject <> nil then
  begin
    GetMinMax(MinHeight, MaxHeight);
    EditMin.Text := FloatToStr(MinHeight);
    EditMax.Text := FloatToStr(MaxHeight);
  end;
end;

procedure TResetHeightFieldDlg.ButtonApplyMinMaxHeightMapClick(Sender: TObject);
var
  I, J: Integer;
  Height, OldMin, OldMax, MinWanted, MaxWanted: Single;
  Inf: TXCliffInf;
  Gray: Integer;
begin
  if FProject <> nil then
  begin
    GetMinMax(OldMin, OldMax);
    MinWanted := StrToFloatDef(EditMin.Text, 0);
    MaxWanted := StrToFloatDef(EditMax.Text, 2);
    for I := 0 to FProject.Terrain.TerrainData.Width do
      for J := 0 to FProject.Terrain.TerrainData.Height do
      begin
        Height := FProject.Terrain.TerrainData.GetHeightData(I, J) - OldMin;
        Gray := Round(Height / (OldMax - OldMin) * 255);
        Height := (MaxWanted - MinWanted) * ((Gray and $FF) / 255);
        Height := Height + MinWanted;
        FProject.Terrain.TerrainData.SetHeightData(I, J, Height);
        Inf := FProject.Terrain.TerrainData.GetCliffInf(I, J);
        Inf.Changed := True;
        FProject.Terrain.TerrainData.SetCliffInf(I, J, Inf);
        FProject.Terrain.UpdateCliffProxyHeight(I, J);
      end;
    if FProject.Terrain.Borders <> nil then
    begin
      FProject.Terrain.Borders.NormalizeTerrainData;
      FProject.Terrain.Borders.ReInithf;
    end;
  end;
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToLeftClick(Sender: TObject);
var
  I, J: Integer;
  Height: Single;
  Offset: Integer;
  Inf: TXCliffInf;
begin
  if FProject <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for I := 0 to FProject.Terrain.TerrainData.Width do
      for J := 0 to FProject.Terrain.TerrainData.Height do
      begin
        Height := FProject.Terrain.TerrainData.GetHeightData(I, J);
        FProject.Terrain.TerrainData.SetHeightData(I - Offset, J, Height);
        Inf := FProject.Terrain.TerrainData.GetCliffInf(I - Offset, J);
        Inf.Changed := True;
        FProject.Terrain.TerrainData.SetCliffInf(I - Offset, J, Inf);
        FProject.Terrain.UpdateCliffProxyHeight(I - Offset, J);
      end;
    if FProject.Terrain.Borders <> nil then
    begin
      FProject.Terrain.Borders.NormalizeTerrainData;
      FProject.Terrain.Borders.ReInithf;
    end;
  end;
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToRightClick(Sender: TObject);
var
  I, J: Integer;
  Height: Single;
  Offset: Integer;
  Inf: TXCliffInf;
begin
  if FProject <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for I := FProject.Terrain.TerrainData.Width downto 0 do
      for J := 0 to FProject.Terrain.TerrainData.Height do
      begin
        Height := FProject.Terrain.TerrainData.GetHeightData(I, J);
        FProject.Terrain.TerrainData.SetHeightData(I + Offset, J, Height);
        Inf := FProject.Terrain.TerrainData.GetCliffInf(I + Offset, J);
        Inf.Changed := True;
        FProject.Terrain.TerrainData.SetCliffInf(I + Offset, J, Inf);
        FProject.Terrain.UpdateCliffProxyHeight(I + Offset, J);
      end;
    if FProject.Terrain.Borders <> nil then
    begin
      FProject.Terrain.Borders.NormalizeTerrainData;
      FProject.Terrain.Borders.ReInithf;
    end;
  end;
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToUpClick(Sender: TObject);
var
  I, J: Integer;
  Height: Single;
  Offset: Integer;
  Inf: TXCliffInf;
begin
  if FProject <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for I := 0 to FProject.Terrain.TerrainData.Width do
      for J := 0 to FProject.Terrain.TerrainData.Height do
      begin
        Height := FProject.Terrain.TerrainData.GetHeightData(I, J);
        FProject.Terrain.TerrainData.SetHeightData(I, J - Offset, Height);
        Inf := FProject.Terrain.TerrainData.GetCliffInf(I, J - Offset);
        Inf.Changed := True;
        FProject.Terrain.TerrainData.SetCliffInf(I, J - Offset, Inf);
        FProject.Terrain.UpdateCliffProxyHeight(I, J - Offset);
      end;
    if FProject.Terrain.Borders <> nil then
    begin
      FProject.Terrain.Borders.NormalizeTerrainData;
      FProject.Terrain.Borders.ReInithf;
    end;
  end;
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToDownClick(Sender: TObject);
var
  I, J: Integer;
  Height: Single;
  Offset: Integer;
  Inf: TXCliffInf;
begin
  if FProject <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for I := 0 to FProject.Terrain.TerrainData.Width do
      for J := FProject.Terrain.TerrainData.Height downto 0 do
      begin
        Height := FProject.Terrain.TerrainData.GetHeightData(I, J);
        FProject.Terrain.TerrainData.SetHeightData(I, J + Offset, Height);
        Inf := FProject.Terrain.TerrainData.GetCliffInf(I, J + Offset);
        Inf.Changed := True;
        FProject.Terrain.TerrainData.SetCliffInf(I, J + Offset, Inf);
        FProject.Terrain.UpdateCliffProxyHeight(I, J + Offset);
      end;
    if FProject.Terrain.Borders <> nil then
    begin
      FProject.Terrain.Borders.NormalizeTerrainData;
      FProject.Terrain.Borders.ReInithf;
    end;
  end;
end;

initialization

finalization
  ReleaseResetHeightFieldDlg;

end.
