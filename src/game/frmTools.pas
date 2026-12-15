unit frmTools;

interface

uses Controls, Graphics, StdCtrls;

type
  TXFrmTools = class(TObject) // @size $04
  public
    class function GetValue(Control: TControl; const Default: AnsiString): AnsiString; overload; // @addr $8C2068
    class function GetValue(Control: TControl; Default: Double): Double; overload; // @addr $8C1F60 @identity GetDoubleValue
    class procedure SetValue(Control: TControl; Value: Double; FormatString: AnsiString); overload; // @addr $8C2440 @identity SetDoubleValue
    class procedure SetValue(Control: TControl; const TextValue: AnsiString); overload; // @addr $8C2178
    class procedure SetBoolValue(Control: TControl; Value: Boolean); // @addr $8C23E8
    class procedure DisableByTag(Control: TControl; Tag: Integer); // @unbound
    class procedure EnableByTag(Control: TControl; Tag: Integer); // @unbound
    class procedure SetColorByTag(Control: TControl; Color: TColor; Tag: Integer); // @unbound
    class function GetIntValue(Control: TControl; Default: Integer): Integer; // @unbound
    class function GetValue(Control: TControl; Default: Integer): Integer; overload; // @unbound
    class procedure SetIntValue(Control: TControl; Value: Integer); // @unbound
    class procedure SetValue(Control: TControl; Value: Integer); overload; // @unbound
    class function GetBoolValue(Control: TControl; Default: Boolean): Boolean; // @unbound
    class function GetValue(Control: TControl; Default: Boolean): Boolean; overload; // @unbound
    class procedure SetValue(Control: TControl; Value: Boolean); overload; // @unbound
    class function GetFloatValue(Control: TControl; Default: Single): Double; // @unbound
    class procedure SetFloatValue(Control: TControl; Value: Single; FormatString: AnsiString); // @unbound
  end;

procedure ListBoxDeleteSelected(ListBox: TListBox); // @unbound

implementation

uses Buttons, Classes, Spin, SysUtils;

procedure ListBoxDeleteSelected(ListBox: TListBox);
var
  I: Integer;
begin
  ListBox.Items.BeginUpdate;
  try
    for I := ListBox.Items.Count - 1 downto 0 do
      if ListBox.Selected[I] then ListBox.Items.Delete(I);
  finally
    ListBox.Items.EndUpdate;
  end;
end;

class procedure TXFrmTools.DisableByTag(Control: TControl; Tag: Integer);
var
  I: Integer;
begin
  for I := 0 to Control.ComponentCount - 1 do
    if (Control.Components[I] is TControl) and
       ((Control.Components[I].Tag = Tag) or (Tag = -1)) then
      TControl(Control.Components[I]).Enabled := False;
end;

class procedure TXFrmTools.EnableByTag(Control: TControl; Tag: Integer);
var
  I: Integer;
begin
  for I := 0 to Control.ComponentCount - 1 do
    if (Control.Components[I] is TControl) and
       ((Control.Components[I].Tag = Tag) or (Tag = -1)) then
      TControl(Control.Components[I]).Enabled := True;
end;

class procedure TXFrmTools.SetColorByTag(Control: TControl; Color: TColor; Tag: Integer);
var
  I: Integer;
begin
  for I := 0 to Control.ComponentCount - 1 do
    if (Control.Components[I].Tag = Tag) or (Tag = -1) then
    begin
      if Control.Components[I] is TEdit then TEdit(Control.Components[I]).Color := Color
      else if Control.Components[I] is TComboBox then TComboBox(Control.Components[I]).Color := Color
      else if Control.Components[I] is TSpinEdit then TSpinEdit(Control.Components[I]).Color := Color;
    end;
end;

class function TXFrmTools.GetIntValue(Control: TControl; Default: Integer): Integer;
begin
  Result := StrToIntDef(GetValue(Control, '*'), Default);
end;

class function TXFrmTools.GetValue(Control: TControl; Default: Boolean): Boolean;
begin
  Result := StrToBoolDef(GetValue(Control, '*'), Default);
end;

{ @routine $8C1F60 TXFrmTools_GetDoubleValue }
class function TXFrmTools.GetValue(Control: TControl; Default: Double): Double; // @identity GetDoubleValue
var
  Text: AnsiString;
begin
  Text := GetValue(Control, '*');
  Text := StringReplace(Text, '.', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  Text := StringReplace(Text, ',', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  Result := StrToFloatDef(Text, Default);
end;
{ @end $8C1F60 }

class function TXFrmTools.GetValue(Control: TControl; Default: Integer): Integer;
begin
  Result := StrToIntDef(GetValue(Control, '*'), Default);
end;

{ @routine $8C2068 TXFrmTools_GetValue }
class function TXFrmTools.GetValue(Control: TControl; const Default: AnsiString): AnsiString;
begin
  Result := Default;
  if Control is TEdit then
    Result := TEdit(Control).Text
  else if Control is TCheckBox then
    Result := BoolToStr(TCheckBox(Control).Checked, True)
  else if Control is TSpinEdit then
    Result := TSpinEdit(Control).Text
  else if Control is TButton then
    Result := TButton(Control).Caption
  else if Control is TBitBtn then
    Result := TBitBtn(Control).Caption
  else if Control is TSpeedButton then
    Result := TSpeedButton(Control).Caption
  else if Control is TLabel then
    Result := TLabel(Control).Caption
  else if Control is TStaticText then
    Result := TStaticText(Control).Caption;
end;
{ @end $8C2068 }

class function TXFrmTools.GetBoolValue(Control: TControl; Default: Boolean): Boolean;
begin
  Result := StrToBoolDef(GetValue(Control, '*'), Default);
end;

class function TXFrmTools.GetFloatValue(Control: TControl; Default: Single): Double;
var
  Text: AnsiString;
begin
  Text := GetValue(Control, '*');
  Text := StringReplace(Text, '.', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  Text := StringReplace(Text, ',', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  Result := StrToFloatDef(Text, Default);
end;

class procedure TXFrmTools.SetIntValue(Control: TControl; Value: Integer);
begin
  SetValue(Control, IntToStr(Value));
end;

class procedure TXFrmTools.SetValue(Control: TControl; Value: Integer);
begin
  SetValue(Control, IntToStr(Value));
end;

{ @routine $8C2178 TXFrmTools_SetValue }
class procedure TXFrmTools.SetValue(Control: TControl; const TextValue: AnsiString);
var
  ChangeHandler: TNotifyEvent;
begin
  if Control is TEdit then
    with TEdit(Control) do
    begin
      ChangeHandler := OnChange;
      OnChange := nil;
      Text := TextValue;
      OnChange := ChangeHandler;
      Exit;
    end;
  if Control is TCheckBox then
    with TCheckBox(Control) do
    begin
      ChangeHandler := OnClick;
      OnClick := nil;
      Checked := StrToBool(TextValue);
      OnClick := ChangeHandler;
      Exit;
    end;
  if Control is TSpinEdit then
    with TSpinEdit(Control) do
    begin
      ChangeHandler := OnChange;
      OnChange := nil;
      Text := TextValue;
      OnChange := ChangeHandler;
      Exit;
    end;
  if Control is TComboBox then
    with TComboBox(Control) do
    begin
      ChangeHandler := OnChange;
      OnChange := nil;
      ItemIndex := StrToIntDef(TextValue, ItemIndex);
      OnChange := ChangeHandler;
      Exit;
    end;
  if Control is TButton then
  begin
    TButton(Control).Caption := TextValue;
    Exit;
  end;
  if Control is TBitBtn then
  begin
    TBitBtn(Control).Caption := TextValue;
    Exit;
  end;
  if Control is TSpeedButton then
  begin
    TSpeedButton(Control).Caption := TextValue;
    Exit;
  end;
  if Control is TLabel then
  begin
    TLabel(Control).Caption := TextValue;
    Exit;
  end;
  if Control is TStaticText then
  begin
    TStaticText(Control).Caption := TextValue;
    Exit;
  end;
  if Control is TMemo then
    with TMemo(Control) do
    begin
      ChangeHandler := OnChange;
      OnChange := nil;
      Lines.Text := TextValue;
      OnChange := ChangeHandler;
    end;
end;
{ @end $8C2178 }

{ @routine $8C23E8 TXFrmTools_SetBoolValue }
class procedure TXFrmTools.SetBoolValue(Control: TControl; Value: Boolean);
begin
  SetValue(Control, BoolToStr(Value, True));
end;
{ @end $8C23E8 }

class procedure TXFrmTools.SetFloatValue(Control: TControl; Value: Single; FormatString: AnsiString);
begin
  SetValue(Control, Format(FormatString, [Value]));
end;

class procedure TXFrmTools.SetValue(Control: TControl; Value: Boolean);
begin
  SetValue(Control, BoolToStr(Value, True));
end;

{ @routine $8C2440 TXFrmTools_SetDoubleValue }
class procedure TXFrmTools.SetValue(Control: TControl; Value: Double; FormatString: AnsiString); // @identity SetDoubleValue
begin
  SetValue(Control, Format(FormatString, [Value]));
end;
{ @end $8C2440 }

// @unit-initialization $8C24F4
// @unit-finalization $8C24C4
initialization
finalization
end.
