library Carrier;

uses
  TntStdCtrls, TntButtons, TntComCtrls, OSWSerializer, frmConfig;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormConfig;
    1: Result := @CreateConfigForm;
    2: Result := @ReleaseConfigForm;
    3: Result := TTntComboBox;
    4: Result := TTntEdit;
    5: Result := TTntLabel;
    6: Result := TTntSpeedButton;
    7: Result := TTntTabSheet;
    8: Result := TOSWParserStruct;
  end;
end;

exports
  Keep;

begin
end.
