unit dbgctrl;
{$I oc3.inc}

{ Debug control window (menu "Debug Ctrl Window"): eight float cells gDbgFloat0..7 with min/max track bars and
  eight boolean cells gDbgBool0..7 of the debug unit. }

interface

uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls;

type
  TFormDbgCtrl = class(TForm)
    GroupBoxgDbgFloat0: TGroupBox;               { 2F8 }
    EditgDbgFloat0: TEdit;                       { 2FC }
    TrackBarDbgFloat0: TTrackBar;                { 300 }
    EditgDbgFloat0Min: TEdit;                    { 304 }
    EditgDbgFloat0Max: TEdit;                    { 308 }
    GroupBoxgDbgFloat1: TGroupBox;
    EditgDbgFloat1: TEdit;                       { 310 }
    TrackBarDbgFloat1: TTrackBar;
    EditgDbgFloat1Min: TEdit;
    EditgDbgFloat1Max: TEdit;
    GroupBoxgDbgFloat2: TGroupBox;
    EditgDbgFloat2: TEdit;                       { 324 }
    TrackBarDbgFloat2: TTrackBar;
    EditgDbgFloat2Min: TEdit;
    EditgDbgFloat2Max: TEdit;
    GroupBoxgDbgFloat3: TGroupBox;
    EditgDbgFloat3: TEdit;                       { 338 }
    TrackBarDbgFloat3: TTrackBar;
    EditgDbgFloat3Min: TEdit;
    EditgDbgFloat3Max: TEdit;
    GroupBoxgDbgFloat4: TGroupBox;
    EditgDbgFloat4: TEdit;                       { 34C }
    TrackBarDbgFloat4: TTrackBar;
    EditgDbgFloat4Min: TEdit;
    EditgDbgFloat4Max: TEdit;
    GroupBoxgDbgFloat5: TGroupBox;
    EditgDbgFloat5: TEdit;                       { 360 }
    TrackBarDbgFloat5: TTrackBar;
    EditgDbgFloat5Min: TEdit;
    EditgDbgFloat5Max: TEdit;
    GroupBoxgDbgFloat6: TGroupBox;
    EditgDbgFloat6: TEdit;                       { 374 }
    TrackBarDbgFloat6: TTrackBar;
    EditgDbgFloat6Min: TEdit;
    EditgDbgFloat6Max: TEdit;
    GroupBoxgDbgFloat7: TGroupBox;
    EditgDbgFloat7: TEdit;                       { 388 }
    TrackBarDbgFloat7: TTrackBar;
    EditgDbgFloat7Min: TEdit;
    EditgDbgFloat7Max: TEdit;
    CheckBoxgDbgBool0: TCheckBox;                { 398 }
    CheckBoxgDbgBool1: TCheckBox;
    CheckBoxgDbgBool2: TCheckBox;
    CheckBoxgDbgBool3: TCheckBox;
    CheckBoxgDbgBool4: TCheckBox;
    CheckBoxgDbgBool5: TCheckBox;
    CheckBoxgDbgBool6: TCheckBox;
    CheckBoxgDbgBool7: TCheckBox;                { 3B4 }
    procedure TrackBarDbgFloatChange(Sender: TObject);                  { 0x8CD348 }
    procedure EditgDbgFloatChange(Sender: TObject);                     { 0x8CD5F0 }
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char);        { 0x8CD8C8 }
    procedure CheckBoxgDbgBoolClick(Sender: TObject);                   { 0x8CD8FC }
  end;

var
  FormDbgCtrl: TFormDbgCtrl = nil;               { 0x9059D8 }

function Sub_008CD0F4: TFormDbgCtrl;             { the debug control window (created on first use) }

implementation

{$R *.lfm}

uses OSWGeometry, OSWUtils, debug, GameUnit429;

procedure SetDbgFloat(Tag: Integer; V: Single);
begin
  case Tag of
    0: gDbgFloat0 := V;
    1: gDbgFloat1 := V;
    2: gDbgFloat2 := V;
    3: gDbgFloat3 := V;
    4: gDbgFloat4 := V;
    5: gDbgFloat5 := V;
    6: gDbgFloat6 := V;
    7: gDbgFloat7 := V;
  end;
end;

{ 0x8CD0F4 }
function Sub_008CD0F4: TFormDbgCtrl;
begin
  if FormDbgCtrl = nil then
    FormDbgCtrl := TFormDbgCtrl.Create(nil);
  FormDbgCtrl.EditgDbgFloat0.Text := Sub_0089A60C(gDbgFloat0);
  FormDbgCtrl.EditgDbgFloat1.Text := Sub_0089A60C(gDbgFloat1);
  FormDbgCtrl.EditgDbgFloat2.Text := Sub_0089A60C(gDbgFloat2);
  FormDbgCtrl.EditgDbgFloat3.Text := Sub_0089A60C(gDbgFloat3);
  FormDbgCtrl.EditgDbgFloat4.Text := Sub_0089A60C(gDbgFloat4);
  FormDbgCtrl.EditgDbgFloat5.Text := Sub_0089A60C(gDbgFloat5);
  FormDbgCtrl.EditgDbgFloat6.Text := Sub_0089A60C(gDbgFloat6);
  FormDbgCtrl.EditgDbgFloat7.Text := Sub_0089A60C(gDbgFloat7);
  FormDbgCtrl.CheckBoxgDbgBool0.Checked := gDbgBool0;
  FormDbgCtrl.CheckBoxgDbgBool1.Checked := gDbgBool1;
  FormDbgCtrl.CheckBoxgDbgBool2.Checked := gDbgBool2;
  FormDbgCtrl.CheckBoxgDbgBool3.Checked := gDbgBool3;
  FormDbgCtrl.CheckBoxgDbgBool4.Checked := gDbgBool4;
  FormDbgCtrl.CheckBoxgDbgBool5.Checked := gDbgBool5;
  FormDbgCtrl.CheckBoxgDbgBool6.Checked := gDbgBool6;
  FormDbgCtrl.CheckBoxgDbgBool7.Checked := gDbgBool7;
  Result := FormDbgCtrl;
end;

{ 0x8CD348 }
procedure TFormDbgCtrl.TrackBarDbgFloatChange(Sender: TObject);
var
  S: AnsiString;
  Lo, Hi, F, V: Single;
  T: Extended;
begin
  S := IntToStr(TComponent(Sender).Tag);
  Lo := TXFrmTools.Sub_008C1F60(FindComponent('EditgDbgFloat' + S + 'Min'), 0);
  Hi := TXFrmTools.Sub_008C1F60(FindComponent('EditgDbgFloat' + S + 'Max'), Lo + 1);
  T := TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Max - TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Min;
  F := TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Position / T;
  V := Sub_004A2B6C(Lo, Hi, F);
  TXFrmTools.Sub_008C2440(FindComponent('EditgDbgFloat' + S), '%0.4f', V);
  SetDbgFloat(TComponent(Sender).Tag, V);
end;

{ 0x8CD5F0 }
procedure TFormDbgCtrl.EditgDbgFloatChange(Sender: TObject);
var
  S: AnsiString;
  Lo, Hi, F, V: Single;
begin
  S := IntToStr(TComponent(Sender).Tag);
  Lo := TXFrmTools.Sub_008C1F60(FindComponent('EditgDbgFloat' + S + 'Min'), 0);
  Hi := TXFrmTools.Sub_008C1F60(FindComponent('EditgDbgFloat' + S + 'Max'), Lo + 1);
  V := TXFrmTools.Sub_008C1F60(FindComponent('EditgDbgFloat' + S), Lo);
  F := V / (Hi - Lo);
  TTrackBar(FindComponent('TrackBarDbgFloat' + S)).OnChange := nil;
  TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Position :=
    Sub_004A6A5C((TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Max -
      TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Min) * F);
  TTrackBar(FindComponent('TrackBarDbgFloat' + S)).OnChange := TrackBarDbgFloatChange;
  SetDbgFloat(TComponent(Sender).Tag, V);
end;

{ 0x8CD8C8 }
procedure TFormDbgCtrl.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  case Key of
    ',', '.': Key := DefaultFormatSettings.DecimalSeparator;
  else
    if (Key <> #8) and not (Key in ['-', '0'..'9']) then Key := #0;
  end;
end;

{ 0x8CD8FC }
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

end.
