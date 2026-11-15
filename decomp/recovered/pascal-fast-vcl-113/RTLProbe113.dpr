library RTLProbe113;
uses Forms,StdCtrls,ExtCtrls,Dialogs,ComCtrls,MultiMon;
var Refs:array[0..15]of TClass;
procedure Keep;
begin Refs[0]:=TForm;Refs[1]:=TApplication;Refs[2]:=TScreen;Refs[3]:=TButton;Refs[4]:=TEdit;Refs[5]:=TLabel;Refs[6]:=TListBox;Refs[7]:=TComboBox;Refs[8]:=TPanel;Refs[9]:=TTimer;Refs[10]:=TImage;Refs[11]:=TOpenDialog;Refs[12]:=TSaveDialog;Refs[13]:=TTreeView;Refs[14]:=TListView;Refs[15]:=TStatusBar;end;
exports Keep;
begin end.
