library Carrier;

uses
  Controls, StdCtrls, Buttons, Spin, frmTools;

function Keep(AControl: TControl): Double; stdcall;
begin
  TXFrmTools.SetColorByTag(AControl, 0, 0);
  TXFrmTools.SetIntValue(AControl, TXFrmTools.GetIntValue(AControl, 0));
  TXFrmTools.SetValue(AControl, 0);
  TXFrmTools.SetValue(AControl, TXFrmTools.GetValue(AControl, ''));
  TXFrmTools.SetBoolValue(AControl, False);
  TXFrmTools.SetFloatValue(AControl, TXFrmTools.GetFloatValue(AControl, 0), '%f');
  TXFrmTools.SetValue(AControl, False);
  Result := TXFrmTools.GetValue(AControl, 1.5);
  TXFrmTools.SetValue(AControl, Result, '%f');
end;

// A class that is only tested with "is" is linked as nil
function KeepClass(Index: Integer): TClass; stdcall;
begin
  case Index of
    0: Result := TEdit;
    1: Result := TCheckBox;
    2: Result := TSpinEdit;
    3: Result := TComboBox;
    4: Result := TButton;
    5: Result := TBitBtn;
    6: Result := TSpeedButton;
    7: Result := TLabel;
    8: Result := TStaticText;
  else
    Result := TMemo;
  end;
end;

exports
  Keep, KeepClass;

begin
end.
