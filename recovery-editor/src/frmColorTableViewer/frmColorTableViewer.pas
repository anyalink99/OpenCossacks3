unit frmColorTableViewer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Grids, XColorTable;

type
  TFormColorTableViewer = class(TForm)
    StringGrid: TStringGrid;
    procedure StringGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure StringGridDblClick(Sender: TObject);
    procedure StringGridClick(Sender: TObject);
  private
    FColorTableInterface: TXColorTableInterface;
    FSelectedTable: Integer;
    FFormParent: TForm;
    procedure SetColorTableInterface(Value: TXColorTableInterface);
  published
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write SetColorTableInterface;
    property FormParent: TForm read FFormParent write FFormParent;
  end;

function FormColorTableViewer: TFormColorTableViewer;

implementation

uses
  Types, OSWScene, frmColorTableInterface;

{$R *.dfm}

var
  vFormColorTableViewer: TFormColorTableViewer;

function FormColorTableViewer: TFormColorTableViewer;
begin
  if vFormColorTableViewer = nil then
  begin
    vFormColorTableViewer := TFormColorTableViewer.Create(nil);
    vFormColorTableViewer.StringGrid.DoubleBuffered := True;
    vFormColorTableViewer.FSelectedTable := -1;
    vFormColorTableViewer.FFormParent := nil;
  end;
  Result := vFormColorTableViewer;
end;

procedure TFormColorTableViewer.SetColorTableInterface(Value: TXColorTableInterface);
var
  I: Integer;
begin
  FColorTableInterface := Value;
  if FColorTableInterface <> nil then
  begin
    StringGrid.RowCount := 25;
    StringGrid.ColCount := 19;
    StringGrid.DefaultRowHeight := Abs(StringGrid.Font.Height) * 12 + 5;
    StringGrid.DefaultColWidth := 150;
    StringGrid.RowHeights[0] := Abs(StringGrid.Font.Height);
    StringGrid.ColWidths[0] := 30;
    for I := 14 to 18 do
      StringGrid.ColWidths[I] := 50;
  end;
end;

const
  cFieldNames: array[1..18] of string = ('SkyDomeHorizon', 'SkyDomeTop', 'Fog', 'Ambient', 'CloudFogColor',
    'CloudColor', 'LSAmbient', 'LSDiffuse', 'LSSpecular', 'MoonAmbient', 'MoonDiffuse', 'MoonSpecular',
    'ShadowBlendingDiffuse', 'FogStart', 'FogEnd', 'FogMode', 'HFogStart', 'HFogMode');
  cFogModeNames: array[TFogMode] of string = ('fmLinear', 'fmExp', 'fmExp2');

procedure TFormColorTableViewer.StringGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
var
  S: string;
  Color: TColorVector4b;
  I: Integer;
begin
  with StringGrid.Canvas do
    if (ACol = 0) and (ARow > 0) then
    begin
      if StringGrid.Row = ARow then
        Brush.Color := clGray
      else
        Brush.Color := StringGrid.FixedColor;
      FillRect(Rect);
      TextRect(Rect, Rect.Left + 5, Rect.Top + 50, IntToStr(ARow - 1));
    end
    else if (ACol > 0) and (ARow = 0) then
    begin
      Brush.Color := StringGrid.FixedColor;
      FillRect(Rect);
      TextRect(Rect, Rect.Left + 5, Rect.Top, cFieldNames[ACol]);
    end
    else if (ACol > 0) and (ARow > 0) then
    begin
      Brush.Color := clWhite;
      FillRect(Rect);
      Brush.Style := bsClear;
      for I := 0 to 11 do
      begin
        if I = FSelectedTable then
        begin
          Brush.Color := clSilver;
          Brush.Style := bsSolid;
          Pen.Color := clBlack;
          Rectangle(Types.Rect(Rect.Left, Abs(StringGrid.Font.Height) * I + Rect.Top, Rect.Right,
            Abs(StringGrid.Font.Height) * (I + 1) + Rect.Top));
          Brush.Style := bsClear;
        end;
        S := '';
        Brush.Style := bsClear;
        TextRect(Rect, Rect.Left + 2, Abs(StringGrid.Font.Height) * I + Rect.Top, IntToStr(I) + ' : ');
        case ACol - 1 of
          0: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FSkyDomeTop;
          1: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FSkyDomeHorizon;
          2: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FFog;
          3: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FAmbient;
          4: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FCloudFogColor;
          5: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FCloudColor;
          6: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FLSAmbient;
          7: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FLSDiffuse;
          8: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FLSSpecular;
          9: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FMoonAmbient;
          10: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FMoonDiffuse;
          11: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FMoonSpecular;
          12: Color := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FShadowBlendingDiffuse;
          13: S := IntToStr(ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FFogStart);
          14: S := IntToStr(ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FFogEnd);
          15: S := cFogModeNames[ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FFogMode];
          16: S := IntToStr(ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FHFogStart);
          17: S := cFogModeNames[ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FHFogMode];
        end;
        if ACol <= 13 then
        begin
          S := VectorAsString2(Color);
          TextRect(Rect, Rect.Left + 25, Abs(StringGrid.Font.Height) * I + Rect.Top, S);
          Brush.Style := bsSolid;
          Brush.Color := RGB(Color[0], Color[1], Color[2]);
          Pen.Color := clBlack;
          Rectangle(Types.Rect(Rect.Left + 120, Abs(StringGrid.Font.Height) * I + Rect.Top + 2, Rect.Right - 5,
            Abs(StringGrid.Font.Height) * (I + 1) + Rect.Top - 2));
        end
        else
          TextRect(Rect, Rect.Left + 25, Abs(StringGrid.Font.Height) * I + Rect.Top, S);
      end;
    end;
end;

procedure TFormColorTableViewer.StringGridDblClick(Sender: TObject);
var
  P: TPoint;
  Rect: TRect;
  I, J: Integer;
begin
  P := StringGrid.ScreenToClient(Mouse.CursorPos);
  Rect := StringGrid.CellRect(StringGrid.Col, StringGrid.Row);
  I := (P.Y - Rect.Top) div Abs(StringGrid.Font.Height);
  if (I >= 0) and (I < 12) and (StringGrid.Row > 0) and (StringGrid.Col > 0) then
  begin
    FSelectedTable := I;
    if (GetAsyncKeyState(VK_CONTROL) < 0) and (FormParent <> nil) then
    begin
        TColorTableInterfaceForm(FormParent).ListBoxMonth.ItemIndex := I;
        if TColorTableInterfaceForm(FormParent).ListBoxMonth.MultiSelect then
          for J := 0 to TColorTableInterfaceForm(FormParent).ListBoxMonth.Items.Count - 1 do
            TColorTableInterfaceForm(FormParent).ListBoxMonth.Selected[J] := False;
        TColorTableInterfaceForm(FormParent).ListBoxMonth.Selected[I] := True;
        if StringGrid.Row < 24 then
        begin
          TColorTableInterfaceForm(FormParent).ListBoxHour.ItemIndex := StringGrid.Row - 1;
          if TColorTableInterfaceForm(FormParent).ListBoxHour.MultiSelect then
            for J := 0 to TColorTableInterfaceForm(FormParent).ListBoxHour.Items.Count - 1 do
              TColorTableInterfaceForm(FormParent).ListBoxHour.Selected[J] := False;
          TColorTableInterfaceForm(FormParent).ListBoxHour.Selected[StringGrid.Row - 1] := True;
        end;
        if StringGrid.Col < 13 then
        begin
          TColorTableInterfaceForm(FormParent).ListBoxType.ItemIndex := StringGrid.Col - 1;
          if TColorTableInterfaceForm(FormParent).ListBoxType.MultiSelect then
            for J := 0 to TColorTableInterfaceForm(FormParent).ListBoxType.Items.Count - 1 do
              TColorTableInterfaceForm(FormParent).ListBoxType.Selected[J] := False;
          TColorTableInterfaceForm(FormParent).ListBoxType.Selected[StringGrid.Col - 1] := True;
        end;
        TColorTableInterfaceForm(FormParent).UpdateData;
      end;
  end;
  StringGrid.Invalidate;
end;

procedure TFormColorTableViewer.StringGridClick(Sender: TObject);
begin
  StringGrid.Invalidate;
end;

end.
