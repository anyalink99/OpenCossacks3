library TntProbe112;
uses TntClasses,TntWideStrings,TntStdCtrls,TntControls,TntForms,TntActnList,TntMenus,TntComCtrls,TntButtons;
var Refs:array[0..11]of TClass;
procedure Keep;begin
Refs[0]:=TTntStringList;
Refs[1]:=TTntEdit;
Refs[2]:=TTntComboBox;
Refs[3]:=TTntListBox;
Refs[4]:=TTntLabel;
Refs[5]:=TTntButton;
Refs[6]:=TTntAction;
Refs[7]:=TTntMenuItem;
Refs[8]:=TTntTabSheet;
Refs[9]:=TTntPageControl;
Refs[10]:=TTntSpeedButton;
Refs[11]:=TTntForm;
end;
exports Keep;
begin end.
