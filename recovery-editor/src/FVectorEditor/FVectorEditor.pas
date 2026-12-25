unit FVectorEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  TVectorEditorForm = class(TForm)
    EDx: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    EDy: TEdit;
    EDz: TEdit;
    BBok: TBitBtn;
    BBcancel: TBitBtn;
    SpeedButton1: TSpeedButton;
    SBmX: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SBmY: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SBmZ: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SBUnit: TSpeedButton;
    SpeedButton: TSpeedButton;
    Bevel1: TBevel;
    SBInvert: TSpeedButton;
    procedure TBxClick(Sender: TObject);
    procedure TByClick(Sender: TObject);
    procedure TBzClick(Sender: TObject);
    procedure TBnullClick(Sender: TObject);
    procedure EDxChange(Sender: TObject);
    procedure EDyChange(Sender: TObject);
    procedure EDzChange(Sender: TObject);
    procedure SBmXClick(Sender: TObject);
    procedure SBmYClick(Sender: TObject);
    procedure SBmZClick(Sender: TObject);
    procedure SBUnitClick(Sender: TObject);
    procedure SpeedButtonClick(Sender: TObject);
    procedure SBInvertClick(Sender: TObject);
    procedure EDxKeyPress(Sender: TObject; var Key: Char);
  private
    FX: Single;
    FY: Single;
    FZ: Single;
    FModified: Boolean;
    procedure TestInput(Edit: TEdit; var Dest: Single);
  public
    function Execute(var X, Y, Z: Single): Boolean;
    property Modified: Boolean read FModified;
  end;

function VectorEditorForm: TVectorEditorForm;
procedure ReleaseVectorEditorForm;

implementation

uses
  OSWVectorTypes, OSWGeometry;

{$R *.dfm}

var
  vVectorEditorForm: TVectorEditorForm;

function VectorEditorForm: TVectorEditorForm;
begin
  if not Assigned(vVectorEditorForm) then
    vVectorEditorForm := TVectorEditorForm.Create(nil);
  Result := vVectorEditorForm;
end;

procedure ReleaseVectorEditorForm;
begin
  if Assigned(vVectorEditorForm) then
  begin
    vVectorEditorForm.Free;
    vVectorEditorForm := nil;
  end;
end;

function TVectorEditorForm.Execute(var X, Y, Z: Single): Boolean;
begin
  FModified := False;
  FX := X;
  FY := Y;
  FZ := Z;
  EDx.Text := FloatToStr(FX);
  EDy.Text := FloatToStr(FY);
  EDz.Text := FloatToStr(FZ);
  Result := ShowModal = mrOk;
  if Result then
  begin
    X := FX;
    Y := FY;
    Z := FZ;
  end;
end;

procedure TVectorEditorForm.TestInput(Edit: TEdit; var Dest: Single);
begin
  if Visible then
  try
    Dest := StrToFloat(Edit.Text);
    BBok.Enabled := True;
  except
    BBok.Enabled := False;
  end;
end;

procedure TVectorEditorForm.TBxClick(Sender: TObject);
begin
  EDx.Text := '1';
  EDy.Text := '0';
  EDz.Text := '0';
  FModified := True;
end;

procedure TVectorEditorForm.TByClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '1';
  EDz.Text := '0';
  FModified := True;
end;

procedure TVectorEditorForm.TBzClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '0';
  EDz.Text := '1';
  FModified := True;
end;

procedure TVectorEditorForm.TBnullClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '0';
  EDz.Text := '0';
  FModified := True;
end;

procedure TVectorEditorForm.EDxChange(Sender: TObject);
begin
  TestInput(EDx, FX);
end;

procedure TVectorEditorForm.EDyChange(Sender: TObject);
begin
  TestInput(EDy, FY);
end;

procedure TVectorEditorForm.EDzChange(Sender: TObject);
begin
  TestInput(EDz, FZ);
end;

procedure TVectorEditorForm.SBmXClick(Sender: TObject);
begin
  EDx.Text := '-1';
  EDy.Text := '0';
  EDz.Text := '0';
  FModified := True;
end;

procedure TVectorEditorForm.SBmYClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '-1';
  EDz.Text := '0';
  FModified := True;
end;

procedure TVectorEditorForm.SBmZClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '0';
  EDz.Text := '-1';
  FModified := True;
end;

procedure TVectorEditorForm.SBUnitClick(Sender: TObject);
begin
  EDx.Text := '1';
  EDy.Text := '1';
  EDz.Text := '1';
  FModified := True;
end;

procedure TVectorEditorForm.SpeedButtonClick(Sender: TObject);
var
  V: TAffineVector;
begin
  SetVector(V, StrToFloatDef(EDx.Text, 0), StrToFloatDef(EDy.Text, 0), StrToFloatDef(EDz.Text, 0));
  if VectorLength(V) = 0 then
    V := NullVector
  else
    NormalizeVector(V);
  EDx.Text := FloatToStr(V[0]);
  EDy.Text := FloatToStr(V[1]);
  EDz.Text := FloatToStr(V[2]);
  FModified := True;
end;

procedure TVectorEditorForm.SBInvertClick(Sender: TObject);
var
  V: TAffineVector;
begin
  SetVector(V, StrToFloatDef(EDx.Text, 0), StrToFloatDef(EDy.Text, 0), StrToFloatDef(EDz.Text, 0));
  NegateVector(V);
  EDx.Text := FloatToStr(V[0]);
  EDy.Text := FloatToStr(V[1]);
  EDz.Text := FloatToStr(V[2]);
  FModified := True;
end;

procedure TVectorEditorForm.EDxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

initialization

finalization
  ReleaseVectorEditorForm;

end.
