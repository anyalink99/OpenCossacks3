library RTLProbe117;
uses Menus,ImgList,ActnList,Buttons,ExtDlgs;
var Refs:array[0..9]of TClass;
procedure Keep;
begin Refs[0]:=TMainMenu;Refs[1]:=TPopupMenu;Refs[2]:=TMenuItem;Refs[3]:=TCustomImageList;Refs[4]:=TAction;Refs[5]:=TActionList;Refs[6]:=TBitBtn;Refs[7]:=TSpeedButton;Refs[8]:=TOpenPictureDialog;Refs[9]:=TSavePictureDialog;end;
exports Keep;
begin end.
