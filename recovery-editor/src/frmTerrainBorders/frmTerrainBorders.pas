unit frmTerrainBorders;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Grids, XTerrainBorders,
  XTerrainDataLite;

type
  TFormTerrainBorders = class(TForm)
    ButtonMT: TButton;
    ButtonMB: TButton;
    ButtonLM: TButton;
    ButtonRM: TButton;
    ButtonRB: TButton;
    ButtonLT: TButton;
    ButtonRT: TButton;
    ButtonLB: TButton;
    EditWidth: TEdit;
    LabelWidth: TLabel;
    EditStep: TEdit;
    LabelStep: TLabel;
    ButtonApply: TButton;
    ButtonSmooth: TButton;
    EditMin: TEdit;
    EditMax: TEdit;
    LabelMin: TLabel;
    LabelMax: TLabel;
    CheckBoxDL: TCheckBox;
    EditPX: TEdit;
    EditPY: TEdit;
    CheckBoxEnabled: TCheckBox;
    CheckBoxVisible: TCheckBox;
    CheckBoxExport: TCheckBox;
    CheckBoxTiles: TCheckBox;
    ButtonNormalizeHeightData: TButton;
    ButtonScaleHMToMinMax: TButton;
    procedure ButtonApplyClick(Sender: TObject);
    procedure EditWidthEnter(Sender: TObject);
    procedure EditStepEnter(Sender: TObject);
    procedure ButtonLTClick(Sender: TObject);
    procedure ButtonRTClick(Sender: TObject);
    procedure ButtonLBClick(Sender: TObject);
    procedure ButtonRBClick(Sender: TObject);
    procedure ButtonMTClick(Sender: TObject);
    procedure ButtonMBClick(Sender: TObject);
    procedure ButtonLMClick(Sender: TObject);
    procedure ButtonRMClick(Sender: TObject);
    procedure ButtonSmoothClick(Sender: TObject);
    procedure ButtonMTMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure CheckBoxDLClick(Sender: TObject);
    procedure EditPXChange(Sender: TObject);
    procedure EditPYChange(Sender: TObject);
    procedure CheckBoxEnabledClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure ButtonNormalizeHeightDataClick(Sender: TObject);
    procedure ButtonScaleHMToMinMaxClick(Sender: TObject);
  private
    FTerrainBorders: TXTerrainBorders;
    procedure UpdateData;
    procedure SetTerrainBorders(Value: TXTerrainBorders);
    procedure SaveToTiles(P1: TXTerrainDataLite);
    procedure LoadFromTiles(P1: TXTerrainDataLite);
    procedure SaveToImage(P1: TXTerrainDataLite);
    procedure LoadFromImage(P1: TXTerrainDataLite);
  public
    property TerrainBorders: TXTerrainBorders read FTerrainBorders write SetTerrainBorders;
  end;

var
  vFormTerrainBorders: TFormTerrainBorders;

function FormTerrainBorders: TFormTerrainBorders;
procedure ReleaseFormTerrainBorders;

implementation

uses
  OSWGeometry, OSWCrossPlatform;

{$R *.dfm}

procedure ReleaseFormTerrainBorders;
begin
  if Assigned(vFormTerrainBorders) then
  begin
    vFormTerrainBorders.Free;
    vFormTerrainBorders := nil;
  end;
end;

function FormTerrainBorders: TFormTerrainBorders;
begin
  if not Assigned(vFormTerrainBorders) then
    vFormTerrainBorders := TFormTerrainBorders.Create(nil);
  Result := vFormTerrainBorders;
end;

procedure TFormTerrainBorders.UpdateData;
begin
  if Assigned(FTerrainBorders) then
  begin
    EditWidth.Text := FloatToStr(FTerrainBorders.BorderSize);
    EditStep.Text := FloatToStr(FTerrainBorders.SamplingStep);
    CheckBoxDL.Checked := FTerrainBorders.UseDisplayLists;
    EditPX.Text := FloatToStr(FTerrainBorders.PolygonFactor);
    EditPY.Text := FloatToStr(FTerrainBorders.PolygonUnits);
    CheckBoxEnabled.Checked := FTerrainBorders.Enabled;
    CheckBoxVisible.Checked := FTerrainBorders.Visible;
  end;
end;

procedure TFormTerrainBorders.SetTerrainBorders(Value: TXTerrainBorders);
begin
  FTerrainBorders := Value;
  UpdateData;
end;

procedure TFormTerrainBorders.ButtonApplyClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    FTerrainBorders.Width := StrToFloat(EditWidth.Text);
    FTerrainBorders.Step := StrToFloat(EditStep.Text);
  end;
end;

procedure TFormTerrainBorders.EditWidthEnter(Sender: TObject);
begin
  ButtonApplyClick(Self);
end;

procedure TFormTerrainBorders.EditStepEnter(Sender: TObject);
begin
  ButtonApplyClick(Self);
end;

procedure TFormTerrainBorders.SaveToTiles(P1: TXTerrainDataLite);
var
  FileName: string;
begin
  if Assigned(P1) and SaveDialog(FileName, 'Export to tiledata file') then
    P1.SaveToFile(FileName);
end;

procedure TFormTerrainBorders.LoadFromTiles(P1: TXTerrainDataLite);
var
  FileName: string;
  TerrainData: TXTerrainDataLite;
  I, J: Integer;
begin
  if Assigned(P1) and OpenDialog(FileName, 'Import from tiledata file') then
  begin
    TerrainData := TXTerrainDataLite.Create;
    TerrainData.LoadFromFile(FileName);
    for I := 0 to P1.Width do
      for J := 0 to P1.Height do
        if (I < TerrainData.Width) and (J < TerrainData.Height) then
          P1.TileInf[I, J] := TerrainData.TileInf[I, J];
    TerrainData.Free;
  end;
end;

procedure TFormTerrainBorders.SaveToImage(P1: TXTerrainDataLite);
var
  Bitmap: TBitmap;
  I, J: Integer;
  Height: Single;
  MinHeight, MaxHeight: Single;
  FileName: string;
  Gray: Byte;
  Color: TColor;

  procedure GetMinMax(var AMin, AMax: Single);
  var
    X, Y: Integer;
  begin
    AMin := 3.4E38;
    AMax := -3.4E38;
    for X := 0 to P1.Width - 1 do
      for Y := 0 to P1.Height - 1 do
      begin
        if P1.HeightData[X, Y] < AMin then
          AMin := P1.HeightData[X, Y];
        if P1.HeightData[X, Y] > AMax then
          AMax := P1.HeightData[X, Y];
      end;
  end;

begin
  if SavePictureDialog(FileName, 'Export to 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.PixelFormat := pf24bit;
    Bitmap.Width := P1.Width + 1;
    Bitmap.Height := P1.Height + 1;
    GetMinMax(MinHeight, MaxHeight);
    EditMin.Text := FloatToStr(MinHeight);
    EditMax.Text := FloatToStr(MaxHeight);
    for I := 0 to P1.Width do
      for J := 0 to P1.Height do
      begin
        Height := P1.HeightData[I, J] - MinHeight;
        Gray := Round(Height / (MaxHeight - MinHeight) * 255);
        Color := RGB(Gray, Gray, Gray);
        Bitmap.Canvas.Pixels[I, J] := Color;
      end;
    Bitmap.SaveToFile(FileName);
    Bitmap.Free;
  end;
end;

procedure TFormTerrainBorders.LoadFromImage(P1: TXTerrainDataLite);
var
  Bitmap: TBitmap;
  I, J: Integer;
  FileName: string;
  Color: TColor;
begin
  if Assigned(P1) and OpenPictureDialog(FileName, 'Import from 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.LoadFromFile(FileName);
    for I := 0 to P1.Width do
      for J := 0 to P1.Height do
        if (I < Bitmap.Width) and (J < Bitmap.Height) then
        begin
          Color := Bitmap.Canvas.Pixels[J, I];
          Color := ColorToRGB(Color);
          P1.HeightData[I, J] := (StrToFloat(EditMax.Text) - StrToFloat(EditMin.Text)) * (Byte(Color) / 256) +
            StrToFloat(EditMin.Text);
        end;
    Bitmap.Free;
  end;
end;

procedure TFormTerrainBorders.ButtonLTClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[0])
      else
        SaveToImage(FTerrainBorders.Grids[0]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[0])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[0]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonRTClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[2])
      else
        SaveToImage(FTerrainBorders.Grids[2]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[2])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[2]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonLBClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[5])
      else
        SaveToImage(FTerrainBorders.Grids[5]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[5])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[5]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonRBClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[7])
      else
        SaveToImage(FTerrainBorders.Grids[7]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[7])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[7]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonMTClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[1])
      else
        SaveToImage(FTerrainBorders.Grids[1]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[1])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[1]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonMBClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[6])
      else
        SaveToImage(FTerrainBorders.Grids[6]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[6])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[6]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonLMClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[3])
      else
        SaveToImage(FTerrainBorders.Grids[3]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[3])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[3]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonRMClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then
        SaveToTiles(FTerrainBorders.Grids[4])
      else
        SaveToImage(FTerrainBorders.Grids[4]);
    end
    else if CheckBoxTiles.Checked then
      LoadFromTiles(FTerrainBorders.Grids[4])
    else
    begin
      LoadFromImage(FTerrainBorders.Grids[4]);
      FTerrainBorders.ReInitHF;
    end;
  end;
end;

procedure TFormTerrainBorders.ButtonSmoothClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    FTerrainBorders.NormalizeTerrainData;
    FTerrainBorders.ReInitHF;
  end;
end;

procedure TFormTerrainBorders.ButtonMTMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(FTerrainBorders) then
  begin
    ButtonMT.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[1]]);
    ButtonMB.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[6]]);
    ButtonLM.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[3]]);
    ButtonRM.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[4]]);
    ButtonRB.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[7]]);
    ButtonLT.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[0]]);
    ButtonRT.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[2]]);
    ButtonLB.Hint := IntToStr(FTerrainBorders.TriangleCount[FTerrainBorders.Grids[5]]);
  end;
end;

procedure TFormTerrainBorders.CheckBoxDLClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
    FTerrainBorders.UseDisplayLists := CheckBoxDL.Checked;
end;

procedure TFormTerrainBorders.EditPXChange(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
    FTerrainBorders.PolygonFactor := StrToFloatDef(EditPX.Text, 0.5);
end;

procedure TFormTerrainBorders.EditPYChange(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
    FTerrainBorders.PolygonUnits := StrToFloatDef(EditPY.Text, 0.5);
end;

procedure TFormTerrainBorders.CheckBoxEnabledClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
  begin
    FTerrainBorders.Enabled := CheckBoxEnabled.Checked;
    UpdateData;
  end;
end;

procedure TFormTerrainBorders.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
    FTerrainBorders.Visible := CheckBoxVisible.Checked;
end;

procedure TFormTerrainBorders.ButtonNormalizeHeightDataClick(Sender: TObject);
begin
  if Assigned(FTerrainBorders) then
    FTerrainBorders.NormalizeHeightData;
end;

procedure TFormTerrainBorders.ButtonScaleHMToMinMaxClick(Sender: TObject);
var
  MinScale, MaxScale: Single;

  procedure GetMinMax(ATerrainData: TXTerrainDataLite; var AMin, AMax: Single);
  var
    X, Y: Integer;
  begin
    AMin := 3.4E38;
    AMax := -3.4E38;
    for X := 0 to ATerrainData.Width - 1 do
      for Y := 0 to ATerrainData.Height - 1 do
      begin
        if ATerrainData.HeightData[X, Y] < AMin then
          AMin := ATerrainData.HeightData[X, Y];
        if ATerrainData.HeightData[X, Y] > AMax then
          AMax := ATerrainData.HeightData[X, Y];
      end;
  end;

  procedure ScaleToMinMax(ATerrainData: TXTerrainDataLite);
  var
    I, J: Integer;
    Height: Single;
    MinHeight, MaxHeight: Single;
    MinWanted, MaxWanted: Single;
    Gray: Byte;
  begin
    GetMinMax(ATerrainData, MinHeight, MaxHeight);
    MinWanted := MinHeight * MinScale;
    MaxWanted := MaxHeight * MaxScale;
    for I := 0 to ATerrainData.Width do
      for J := 0 to ATerrainData.Height do
      begin
        Height := ATerrainData.HeightData[I, J] - MinHeight;
        Gray := Round(Height / (MaxHeight - MinHeight) * 255);
        Height := (MaxWanted - MinWanted) * (Gray / 255);
        Height := Height + MinWanted;
        ATerrainData.HeightData[I, J] := Height;
      end;
  end;

begin
  if Assigned(FTerrainBorders) then
  begin
    MinScale := StrToFloatDef(EditMin.Text, 1);
    MaxScale := StrToFloatDef(EditMax.Text, 1);
    ScaleToMinMax(FTerrainBorders.Grids[1]);
    ScaleToMinMax(FTerrainBorders.Grids[6]);
    ScaleToMinMax(FTerrainBorders.Grids[3]);
    ScaleToMinMax(FTerrainBorders.Grids[4]);
    ScaleToMinMax(FTerrainBorders.Grids[7]);
    ScaleToMinMax(FTerrainBorders.Grids[0]);
    ScaleToMinMax(FTerrainBorders.Grids[2]);
    ScaleToMinMax(FTerrainBorders.Grids[5]);
    FTerrainBorders.NormalizeTerrainData;
    FTerrainBorders.ReInitHF;
    FTerrainBorders.NormalizeHeightData;
  end;
end;

initialization

finalization
  ReleaseFormTerrainBorders;

end.
