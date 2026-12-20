unit TntStdCtrls;
{$I oc3.inc}

{ Compat: the Tnt Unicode standard controls used by the game's forms (frmConfig). The LCL controls are
  Unicode-capable already (UTF-8 strings), so each Tnt class is the LCL class of the same role; WideString
  values convert implicitly. }

interface

uses Classes, StdCtrls;

type
  TTntCustomEdit = class(TCustomEdit);
  TTntEdit = class(TEdit);
  TTntCustomMemo = class(TCustomMemo);
  TTntMemo = class(TMemo);
  TTntCustomComboBox = class(TCustomComboBox);
  TTntComboBox = class(TComboBox);
  TTntCustomListBox = class(TCustomListBox);
  TTntListBox = class(TListBox);
  TTntCustomLabel = class(TCustomLabel);
  TTntLabel = class(TLabel);
  TTntButton = class(TButton);
  TTntCustomCheckBox = class(TCustomCheckBox);
  TTntCheckBox = class(TCheckBox);
  TTntRadioButton = class(TRadioButton);
  TTntGroupBox = class(TGroupBox);
  TTntScrollBar = class(TScrollBar);

implementation

end.
