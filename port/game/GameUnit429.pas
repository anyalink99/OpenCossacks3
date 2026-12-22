unit GameUnit429;
{$I oc3.inc}

{ Form helper routines of the script/debug tool windows (native unit at 0x8C1F54..0x8C24FB; class TXFrmTools,
  VMT 0x8C1F54, parent TObject, InstanceSize 4). All methods are class methods (EAX = class). Bodies from the
  game disassembly. The native code also tests one class slot (0x8F20B8) that is never stored in the image:
  @IsClass(Obj, nil) is False, so those branches are never taken and are left out. }

interface

uses
  Classes, SysUtils, Controls, StdCtrls, Buttons;

type
  TXFrmTools = class(TObject)
  public
    { 0x8C1F60: the control's text as a float ('.' and ',' replaced by the decimal separator), Def if not a number }
    class function Sub_008C1F60(Control: TObject; Def: Double): Double;
    { 0x8C2068: the text of an edit/check box/button/label/static text, Def for any other control }
    class function Sub_008C2068(Control: TObject; const Def: AnsiString): AnsiString;
    { 0x8C2178: sets the text/state of a control without firing its change/click event }
    class procedure Sub_008C2178(Control: TObject; const S: AnsiString);
    { 0x8C23E8: sets a control from a Boolean ('True'/'False') }
    class procedure Sub_008C23E8(Control: TObject; Value: Boolean);
    { 0x8C2440: sets a control to Format(Fmt, [X]) }
    class procedure Sub_008C2440(Control: TObject; const Fmt: AnsiString; X: Double);
  end;

implementation

uses
  D7StrFloat, D7FloatStr;

{ 0x8C1F60 }
class function TXFrmTools.Sub_008C1F60(Control: TObject; Def: Double): Double;
var
  S: AnsiString;
begin
  S := Sub_008C2068(Control, '*');
  S := StringReplace(S, '.', DefaultFormatSettings.DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  S := StringReplace(S, ',', DefaultFormatSettings.DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  Result := D7StrToFloatDef(S, Def);
end;

{ 0x8C2068 }
class function TXFrmTools.Sub_008C2068(Control: TObject; const Def: AnsiString): AnsiString;
begin
  Result := Def;
  if Control is TEdit then
    Result := TEdit(Control).Text
  else if Control is TCheckBox then
    Result := BoolToStr(TCheckBox(Control).Checked, True)
  else if Control is TButton then
    Result := TButton(Control).Caption
  else if Control is TSpeedButton then
    Result := TSpeedButton(Control).Caption
  else if Control is TLabel then
    Result := TLabel(Control).Caption
  else if Control is TStaticText then
    Result := TStaticText(Control).Caption;
end;

{ 0x8C2178 }
class procedure TXFrmTools.Sub_008C2178(Control: TObject; const S: AnsiString);
var
  Ev, Ev2: TNotifyEvent;
begin
  if Control is TEdit then
  begin
    Ev := TEdit(Control).OnChange;                    { +218 }
    TEdit(Control).OnChange := nil;
    TEdit(Control).Text := S;
    TEdit(Control).OnChange := Ev;
  end
  else if Control is TCheckBox then
  begin
    { native: saves/clears OnClick (+120) around SetChecked; LCL fires OnChange too, so both are held }
    Ev := TCheckBox(Control).OnClick;
    Ev2 := TCheckBox(Control).OnChange;
    TCheckBox(Control).OnClick := nil;
    TCheckBox(Control).OnChange := nil;
    TCheckBox(Control).Checked := StrToBool(S);
    TCheckBox(Control).OnClick := Ev;
    TCheckBox(Control).OnChange := Ev2;
  end
  else if Control is TComboBox then
  begin
    Ev := TComboBox(Control).OnChange;                { +218 }
    TComboBox(Control).OnChange := nil;
    TComboBox(Control).ItemIndex := D7StrToIntDef(S, TComboBox(Control).ItemIndex);
    TComboBox(Control).OnChange := Ev;
  end
  else if Control is TButton then
    TButton(Control).Caption := S
  else if Control is TSpeedButton then
    TSpeedButton(Control).Caption := S
  else if Control is TLabel then
    TLabel(Control).Caption := S
  else if Control is TStaticText then
    TStaticText(Control).Caption := S
  else if Control is TMemo then
  begin
    Ev := TMemo(Control).OnChange;                    { +218 }
    TMemo(Control).OnChange := nil;
    TMemo(Control).Lines.Text := S;                   { +220 Lines, SetTextStr }
    TMemo(Control).OnChange := Ev;
  end;
end;

{ 0x8C23E8 }
class procedure TXFrmTools.Sub_008C23E8(Control: TObject; Value: Boolean);
begin
  Sub_008C2178(Control, BoolToStr(Value, True));
end;

{ 0x8C2440 }
class procedure TXFrmTools.Sub_008C2440(Control: TObject; const Fmt: AnsiString; X: Double);
begin
  Sub_008C2178(Control, D7Format(Fmt, [X]));   { PORT: Delphi 7 Format of a Double (D7FloatStr) }
end;

end.
