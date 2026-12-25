unit frmTerrainBorders;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormTerrainBorders.ButtonApplyClick(Sender: TObject); {@00738D34}
begin
end;

procedure TFormTerrainBorders.EditWidthEnter(Sender: TObject); {@00738DCC}
begin
end;

procedure TFormTerrainBorders.EditStepEnter(Sender: TObject); {@00738DD4}
begin
end;

procedure TFormTerrainBorders.ButtonLTClick(Sender: TObject); {@00739378}
begin
end;

procedure TFormTerrainBorders.ButtonRTClick(Sender: TObject); {@00739420}
begin
end;

procedure TFormTerrainBorders.ButtonLBClick(Sender: TObject); {@007394C8}
begin
end;

procedure TFormTerrainBorders.ButtonRBClick(Sender: TObject); {@00739570}
begin
end;

procedure TFormTerrainBorders.ButtonMTClick(Sender: TObject); {@00739618}
begin
end;

procedure TFormTerrainBorders.ButtonMBClick(Sender: TObject); {@007396C0}
begin
end;

procedure TFormTerrainBorders.ButtonLMClick(Sender: TObject); {@00739768}
begin
end;

procedure TFormTerrainBorders.ButtonRMClick(Sender: TObject); {@00739810}
begin
end;

procedure TFormTerrainBorders.ButtonSmoothClick(Sender: TObject); {@007398B8}
begin
end;

procedure TFormTerrainBorders.ButtonMTMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@007398D8}
begin
end;

procedure TFormTerrainBorders.CheckBoxDLClick(Sender: TObject); {@00739AA0}
begin
end;

procedure TFormTerrainBorders.EditPXChange(Sender: TObject); {@00739AC8}
begin
end;

procedure TFormTerrainBorders.EditPYChange(Sender: TObject); {@00739B38}
begin
end;

procedure TFormTerrainBorders.CheckBoxEnabledClick(Sender: TObject); {@00739BA8}
begin
end;

procedure TFormTerrainBorders.CheckBoxVisibleClick(Sender: TObject); {@00739BD8}
begin
end;

procedure TFormTerrainBorders.ButtonNormalizeHeightDataClick(Sender: TObject); {@00739C00}
begin
end;

procedure TFormTerrainBorders.ButtonScaleHMToMinMaxClick(Sender: TObject); {@00739D84}
begin
end;

procedure TFormTerrainBorders.UpdateData; {@00738BEC}
begin
end;

procedure TFormTerrainBorders.SetTerrainBorders(Value: TXTerrainBorders); {@00738D28}
begin
end;

procedure TFormTerrainBorders.SaveToTiles(P1: TXTerrainDataLite); {@00738DDC}
begin
end;

procedure TFormTerrainBorders.LoadFromTiles(P1: TXTerrainDataLite); {@00738E54}
begin
end;

procedure TFormTerrainBorders.SaveToImage(P1: TXTerrainDataLite); {@00739008}
begin
end;

procedure TFormTerrainBorders.LoadFromImage(P1: TXTerrainDataLite); {@007391AC}
begin
end;

function FormTerrainBorders: TFormTerrainBorders; {@00738BC8}
begin
end;

procedure ReleaseFormTerrainBorders; {@00738BAC}
begin
end;

end.
