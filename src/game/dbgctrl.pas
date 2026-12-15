unit dbgctrl;

interface

uses Forms, StdCtrls, ComCtrls;

type
  TFormDbgCtrl = class(TForm) // @size $3B8
  published
    GroupBoxgDbgFloat0: TGroupBox; // @offset $2F8
    EditgDbgFloat0: TEdit; // @offset $2FC
    TrackBarDbgFloat0: TTrackBar; // @offset $300
    EditgDbgFloat0Min: TEdit; // @offset $304
    EditgDbgFloat0Max: TEdit; // @offset $308
    GroupBoxgDbgFloat1: TGroupBox; // @offset $30C
    EditgDbgFloat1: TEdit; // @offset $310
    TrackBarDbgFloat1: TTrackBar; // @offset $314
    EditgDbgFloat1Min: TEdit; // @offset $318
    EditgDbgFloat1Max: TEdit; // @offset $31C
    GroupBoxgDbgFloat2: TGroupBox; // @offset $320
    EditgDbgFloat2: TEdit; // @offset $324
    TrackBarDbgFloat2: TTrackBar; // @offset $328
    EditgDbgFloat2Min: TEdit; // @offset $32C
    EditgDbgFloat2Max: TEdit; // @offset $330
    GroupBoxgDbgFloat3: TGroupBox; // @offset $334
    EditgDbgFloat3: TEdit; // @offset $338
    TrackBarDbgFloat3: TTrackBar; // @offset $33C
    EditgDbgFloat3Min: TEdit; // @offset $340
    EditgDbgFloat3Max: TEdit; // @offset $344
    GroupBoxgDbgFloat4: TGroupBox; // @offset $348
    EditgDbgFloat4: TEdit; // @offset $34C
    TrackBarDbgFloat4: TTrackBar; // @offset $350
    EditgDbgFloat4Min: TEdit; // @offset $354
    EditgDbgFloat4Max: TEdit; // @offset $358
    GroupBoxgDbgFloat5: TGroupBox; // @offset $35C
    EditgDbgFloat5: TEdit; // @offset $360
    TrackBarDbgFloat5: TTrackBar; // @offset $364
    EditgDbgFloat5Min: TEdit; // @offset $368
    EditgDbgFloat5Max: TEdit; // @offset $36C
    GroupBoxgDbgFloat6: TGroupBox; // @offset $370
    EditgDbgFloat6: TEdit; // @offset $374
    TrackBarDbgFloat6: TTrackBar; // @offset $378
    EditgDbgFloat6Min: TEdit; // @offset $37C
    EditgDbgFloat6Max: TEdit; // @offset $380
    GroupBoxgDbgFloat7: TGroupBox; // @offset $384
    EditgDbgFloat7: TEdit; // @offset $388
    TrackBarDbgFloat7: TTrackBar; // @offset $38C
    EditgDbgFloat7Min: TEdit; // @offset $390
    EditgDbgFloat7Max: TEdit; // @offset $394
    CheckBoxgDbgBool0: TCheckBox; // @offset $398
    CheckBoxgDbgBool1: TCheckBox; // @offset $39C
    CheckBoxgDbgBool2: TCheckBox; // @offset $3A0
    CheckBoxgDbgBool3: TCheckBox; // @offset $3A4
    CheckBoxgDbgBool4: TCheckBox; // @offset $3A8
    CheckBoxgDbgBool5: TCheckBox; // @offset $3AC
    CheckBoxgDbgBool6: TCheckBox; // @offset $3B0
    CheckBoxgDbgBool7: TCheckBox; // @offset $3B4
    procedure TrackBarDbgFloatChange(Sender: TObject); // @addr $8CD348
    procedure EditgDbgFloatChange(Sender: TObject); // @addr $8CD5F0
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char); // @addr $8CD8C8
    procedure CheckBoxgDbgBoolClick(Sender: TObject); // @addr $8CD8FC
  end;

function FormDbgCtrl: TFormDbgCtrl; // @addr $8CD0F4

implementation

uses Classes, Controls, SysUtils, debug, frmTools, OSWUtils, OSWGeometry, frmDWSDebugger;

{$R *.dfm}

var
  FormDbgCtrlInstance: TFormDbgCtrl; // @addr $9059D8

{ @routine $8CD0F4 FormDbgCtrl }
function FormDbgCtrl: TFormDbgCtrl;
begin
  if FormDbgCtrlInstance = nil then
    FormDbgCtrlInstance := TFormDbgCtrl.Create(nil);
  FormDbgCtrlInstance.EditgDbgFloat0.Text := FloatToStrDot(gDbgFloat0);
  FormDbgCtrlInstance.EditgDbgFloat1.Text := FloatToStrDot(gDbgFloat1);
  FormDbgCtrlInstance.EditgDbgFloat2.Text := FloatToStrDot(gDbgFloat2);
  FormDbgCtrlInstance.EditgDbgFloat3.Text := FloatToStrDot(gDbgFloat3);
  FormDbgCtrlInstance.EditgDbgFloat4.Text := FloatToStrDot(gDbgFloat4);
  FormDbgCtrlInstance.EditgDbgFloat5.Text := FloatToStrDot(gDbgFloat5);
  FormDbgCtrlInstance.EditgDbgFloat6.Text := FloatToStrDot(gDbgFloat6);
  FormDbgCtrlInstance.EditgDbgFloat7.Text := FloatToStrDot(gDbgFloat7);
  FormDbgCtrlInstance.CheckBoxgDbgBool0.Checked := gDbgBool0;
  FormDbgCtrlInstance.CheckBoxgDbgBool1.Checked := gDbgBool1;
  FormDbgCtrlInstance.CheckBoxgDbgBool2.Checked := gDbgBool2;
  FormDbgCtrlInstance.CheckBoxgDbgBool3.Checked := gDbgBool3;
  FormDbgCtrlInstance.CheckBoxgDbgBool4.Checked := gDbgBool4;
  FormDbgCtrlInstance.CheckBoxgDbgBool5.Checked := gDbgBool5;
  FormDbgCtrlInstance.CheckBoxgDbgBool6.Checked := gDbgBool6;
  FormDbgCtrlInstance.CheckBoxgDbgBool7.Checked := gDbgBool7;
  Result := FormDbgCtrlInstance;
end;
{ @end $8CD0F4 }

{ @routine $8CD348 TFormDbgCtrl_TrackBarDbgFloatChange }
procedure TFormDbgCtrl.TrackBarDbgFloatChange(Sender: TObject);
var
  IndexName: AnsiString;
  Minimum, Maximum, Fraction, Value: Single;
begin
  IndexName := IntToStr(TComponent(Sender).Tag);
  Minimum := TXFrmTools.GetValue(TControl(FindComponent('EditgDbgFloat' + IndexName + 'Min')), 0.0);
  Maximum := TXFrmTools.GetValue(TControl(FindComponent('EditgDbgFloat' + IndexName + 'Max')), Minimum + 1);
  Fraction := TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).Position /
    (TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).Max -
     TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).Min);
  Value := OSWGeometry.Lerp(Minimum, Maximum, Fraction);
  TXFrmTools.SetValue(TControl(FindComponent('EditgDbgFloat' + IndexName)), Value, '%0.4f');
  case TComponent(Sender).Tag of
    0: gDbgFloat0 := Value;
    1: gDbgFloat1 := Value;
    2: gDbgFloat2 := Value;
    3: gDbgFloat3 := Value;
    4: gDbgFloat4 := Value;
    5: gDbgFloat5 := Value;
    6: gDbgFloat6 := Value;
    7: gDbgFloat7 := Value;
  end;
end;
{ @end $8CD348 }

{ @routine $8CD5F0 TFormDbgCtrl_EditgDbgFloatChange }
procedure TFormDbgCtrl.EditgDbgFloatChange(Sender: TObject);
var
  IndexName: AnsiString;
  Minimum, Maximum, Fraction, Value: Single;
begin
  IndexName := IntToStr(TComponent(Sender).Tag);
  Minimum := TXFrmTools.GetValue(TControl(FindComponent('EditgDbgFloat' + IndexName + 'Min')), 0.0);
  Maximum := TXFrmTools.GetValue(TControl(FindComponent('EditgDbgFloat' + IndexName + 'Max')), Minimum + 1);
  Value := TXFrmTools.GetValue(TControl(FindComponent('EditgDbgFloat' + IndexName)), Minimum);
  Fraction := Value / (Maximum - Minimum);
  TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).OnChange := nil;
  TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).Position := OSWGeometry.Round(
    (TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).Max -
     TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).Min) * Fraction);
  TTrackBar(FindComponent('TrackBarDbgFloat' + IndexName)).OnChange := TrackBarDbgFloatChange;
  case TComponent(Sender).Tag of
    0: gDbgFloat0 := Value;
    1: gDbgFloat1 := Value;
    2: gDbgFloat2 := Value;
    3: gDbgFloat3 := Value;
    4: gDbgFloat4 := Value;
    5: gDbgFloat5 := Value;
    6: gDbgFloat6 := Value;
    7: gDbgFloat7 := Value;
  end;
end;
{ @end $8CD5F0 }

{ @routine $8CD8C8 TFormDbgCtrl_EditFloatKeyPress }
procedure TFormDbgCtrl.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator
  else if Key <> #8 then
    if (Key in ['-', '0'..'9']) = False then
      Key := #0;
end;
{ @end $8CD8C8 }

{ @routine $8CD8FC TFormDbgCtrl_CheckBoxgDbgBoolClick }
procedure TFormDbgCtrl.CheckBoxgDbgBoolClick(Sender: TObject);
begin
  case TComponent(Sender).Tag of
    0: gDbgBool0 := CheckBoxgDbgBool0.Checked;
    1: gDbgBool1 := CheckBoxgDbgBool1.Checked;
    2: gDbgBool2 := CheckBoxgDbgBool2.Checked;
    3: gDbgBool3 := CheckBoxgDbgBool3.Checked;
    4: gDbgBool4 := CheckBoxgDbgBool4.Checked;
    5: gDbgBool5 := CheckBoxgDbgBool5.Checked;
    6: gDbgBool6 := CheckBoxgDbgBool6.Checked;
    7: gDbgBool7 := CheckBoxgDbgBool7.Checked;
  end;
end;
{ @end $8CD8FC }

// @unit-initialization $8CDA24
// @unit-finalization $8CD9F4
initialization
finalization
end.
