unit frmTools;

interface

uses
  Windows, SysUtils, Classes, Graphics, Controls, StdCtrls, Buttons, Spin;

type
  TXFrmTools = class
  public
    // Tag = -1 addresses every child component
    class procedure DisableByTag(AControl: TControl; ATag: Integer);
    class procedure EnableByTag(AControl: TControl; ATag: Integer);
    class procedure SetColorByTag(AControl: TControl; AColor: TColor; ATag: Integer);

    class function GetIntValue(AControl: TControl; Default: Integer): Integer;
    class function GetValue(AControl: TControl; Default: Boolean): Boolean; overload;
    class function GetValue(AControl: TControl; Default: Double): Double; overload;
    class function GetValue(AControl: TControl; Default: Integer): Integer; overload;
    class function GetValue(AControl: TControl; const Default: string): string; overload;
    class function GetBoolValue(AControl: TControl; Default: Boolean): Boolean;
    class function GetFloatValue(AControl: TControl; Default: Single): Double;

    // The setters do not fire the change event of the control
    class procedure SetIntValue(AControl: TControl; AValue: Integer);
    class procedure SetValue(AControl: TControl; AValue: Integer); overload;
    class procedure SetValue(AControl: TControl; const AValue: string); overload;
    class procedure SetBoolValue(AControl: TControl; AValue: Boolean);
    class procedure SetFloatValue(AControl: TControl; AValue: Single; AFormat: string);
    class procedure SetValue(AControl: TControl; AValue: Boolean); overload;
    class procedure SetValue(AControl: TControl; AValue: Double; AFormat: string); overload;
  end;

procedure ListBoxDeleteSelected(AListBox: TListBox);

implementation

procedure ListBoxDeleteSelected(AListBox: TListBox);
var
  I: Integer;
begin
  AListBox.Items.BeginUpdate;
  try
    for I := AListBox.Items.Count - 1 downto 0 do
      if AListBox.Selected[I] then
        AListBox.Items.Delete(I);
  finally
    AListBox.Items.EndUpdate;
  end;
end;

class procedure TXFrmTools.DisableByTag(AControl: TControl; ATag: Integer);
var
  I: Integer;
begin
  for I := 0 to AControl.ComponentCount - 1 do
    if AControl.Components[I] is TControl then
      if (AControl.Components[I].Tag = ATag) or (ATag = -1) then
        TControl(AControl.Components[I]).Enabled := False;
end;

class procedure TXFrmTools.EnableByTag(AControl: TControl; ATag: Integer);
var
  I: Integer;
begin
  for I := 0 to AControl.ComponentCount - 1 do
    if AControl.Components[I] is TControl then
      if (AControl.Components[I].Tag = ATag) or (ATag = -1) then
        TControl(AControl.Components[I]).Enabled := True;
end;

class procedure TXFrmTools.SetColorByTag(AControl: TControl; AColor: TColor; ATag: Integer);
var
  I: Integer;
begin
  for I := 0 to AControl.ComponentCount - 1 do
    if (AControl.Components[I].Tag = ATag) or (ATag = -1) then
    begin
      if AControl.Components[I] is TEdit then
        TEdit(AControl.Components[I]).Color := AColor
      else if AControl.Components[I] is TComboBox then
        TComboBox(AControl.Components[I]).Color := AColor
      else if AControl.Components[I] is TSpinEdit then
        TSpinEdit(AControl.Components[I]).Color := AColor;
    end;
end;

class function TXFrmTools.GetIntValue(AControl: TControl; Default: Integer): Integer;
begin
  Result := StrToIntDef(GetValue(AControl, '*'), Default);
end;

class function TXFrmTools.GetValue(AControl: TControl; Default: Boolean): Boolean;
begin
  Result := StrToBoolDef(GetValue(AControl, '*'), Default);
end;

class function TXFrmTools.GetValue(AControl: TControl; Default: Double): Double;
var
  S: string;
begin
  S := GetValue(AControl, '*');
  S := StringReplace(S, '.', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  S := StringReplace(S, ',', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  Result := StrToFloatDef(S, Default);
end;

class function TXFrmTools.GetValue(AControl: TControl; Default: Integer): Integer;
begin
  Result := StrToIntDef(GetValue(AControl, '*'), Default);
end;

class function TXFrmTools.GetValue(AControl: TControl; const Default: string): string;
begin
  Result := Default;
  if AControl is TEdit then
    Result := TEdit(AControl).Text
  else if AControl is TCheckBox then
    Result := BoolToStr(TCheckBox(AControl).Checked, True)
  else if AControl is TSpinEdit then
    Result := TSpinEdit(AControl).Text
  else if AControl is TButton then
    Result := TButton(AControl).Caption
  else if AControl is TBitBtn then
    Result := TBitBtn(AControl).Caption
  else if AControl is TSpeedButton then
    Result := TSpeedButton(AControl).Caption
  else if AControl is TLabel then
    Result := TLabel(AControl).Caption
  else if AControl is TStaticText then
    Result := TStaticText(AControl).Caption;
end;

class function TXFrmTools.GetBoolValue(AControl: TControl; Default: Boolean): Boolean;
begin
  Result := StrToBoolDef(GetValue(AControl, '*'), Default);
end;

class function TXFrmTools.GetFloatValue(AControl: TControl; Default: Single): Double;
var
  S: string;
begin
  S := GetValue(AControl, '*');
  S := StringReplace(S, '.', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  S := StringReplace(S, ',', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
  Result := StrToFloatDef(S, Default);
end;

class procedure TXFrmTools.SetIntValue(AControl: TControl; AValue: Integer);
begin
  SetValue(AControl, IntToStr(AValue));
end;

class procedure TXFrmTools.SetValue(AControl: TControl; AValue: Integer);
begin
  SetValue(AControl, IntToStr(AValue));
end;

class procedure TXFrmTools.SetValue(AControl: TControl; const AValue: string);
var
  SavedEvent: TNotifyEvent;
begin
  if AControl is TEdit then
    with TEdit(AControl) do
    begin
      SavedEvent := OnChange;
      OnChange := nil;
      Text := AValue;
      OnChange := SavedEvent;
      Exit;
    end;
  if AControl is TCheckBox then
    with TCheckBox(AControl) do
    begin
      SavedEvent := OnClick;
      OnClick := nil;
      Checked := StrToBool(AValue);
      OnClick := SavedEvent;
      Exit;
    end;
  if AControl is TSpinEdit then
    with TSpinEdit(AControl) do
    begin
      SavedEvent := OnChange;
      OnChange := nil;
      Text := AValue;
      OnChange := SavedEvent;
      Exit;
    end;
  if AControl is TComboBox then
    with TComboBox(AControl) do
    begin
      SavedEvent := OnChange;
      OnChange := nil;
      ItemIndex := StrToIntDef(AValue, ItemIndex);
      OnChange := SavedEvent;
      Exit;
    end;
  if AControl is TButton then
  begin
    TButton(AControl).Caption := AValue;
    Exit;
  end;
  if AControl is TBitBtn then
  begin
    TBitBtn(AControl).Caption := AValue;
    Exit;
  end;
  if AControl is TSpeedButton then
  begin
    TSpeedButton(AControl).Caption := AValue;
    Exit;
  end;
  if AControl is TLabel then
  begin
    TLabel(AControl).Caption := AValue;
    Exit;
  end;
  if AControl is TStaticText then
  begin
    TStaticText(AControl).Caption := AValue;
    Exit;
  end;
  if AControl is TMemo then
    with TMemo(AControl) do
    begin
      SavedEvent := OnChange;
      OnChange := nil;
      Lines.Text := AValue;
      OnChange := SavedEvent;
    end;
end;

class procedure TXFrmTools.SetBoolValue(AControl: TControl; AValue: Boolean);
begin
  SetValue(AControl, BoolToStr(AValue, True));
end;

class procedure TXFrmTools.SetFloatValue(AControl: TControl; AValue: Single; AFormat: string);
begin
  SetValue(AControl, Format(AFormat, [AValue]));
end;

class procedure TXFrmTools.SetValue(AControl: TControl; AValue: Boolean);
begin
  SetValue(AControl, BoolToStr(AValue, True));
end;

class procedure TXFrmTools.SetValue(AControl: TControl; AValue: Double; AFormat: string);
begin
  SetValue(AControl, Format(AFormat, [AValue]));
end;

end.
