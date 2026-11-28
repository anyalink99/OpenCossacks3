unit GB008C9DA8;
interface
type
TL = class(TObject)
  procedure b0; virtual; abstract;
  procedure b1; virtual; abstract;
  procedure b2; virtual; abstract;
  procedure b3; virtual; abstract;
  procedure b4; virtual; abstract;
  procedure b5; virtual; abstract;
  procedure b6; virtual; abstract;
  procedure b7; virtual; abstract;
  procedure b8; virtual; abstract;
  procedure b9; virtual; abstract;
  procedure b10; virtual; abstract;
  procedure b11; virtual; abstract;
  procedure b12; virtual; abstract;
  procedure b13; virtual; abstract;
  procedure b14; virtual; abstract;
  procedure b15; virtual; abstract;
  procedure b16; virtual; abstract;
  procedure b17; virtual; abstract;
  procedure b18; virtual; abstract;
  procedure b19; virtual; abstract;
  procedure b20; virtual; abstract;
  procedure b21; virtual; abstract;
  procedure b22; virtual; abstract;
  procedure b23; virtual; abstract;
  procedure b24; virtual; abstract;
  procedure b25; virtual; abstract;
  procedure b26; virtual; abstract;
  procedure b27; virtual; abstract;
  procedure b28; virtual; abstract;
  procedure SaveToFile(const S: AnsiString); virtual; abstract;
end;
TDlg = class(TObject)
  procedure c0; virtual; abstract;
  procedure c1; virtual; abstract;
  procedure c2; virtual; abstract;
  procedure c3; virtual; abstract;
  procedure c4; virtual; abstract;
  procedure c5; virtual; abstract;
  procedure c6; virtual; abstract;
  procedure c7; virtual; abstract;
  procedure c8; virtual; abstract;
  procedure c9; virtual; abstract;
  procedure c10; virtual; abstract;
  procedure c11; virtual; abstract;
  procedure c12; virtual; abstract;
  procedure c13; virtual; abstract;
  procedure c14; virtual; abstract;
  function Execute: Boolean; virtual; abstract;
  function dep_0043F5B8: AnsiString;
end;
TM = class(TObject)
  Pad: array[0..$244-4-1] of Byte;
  F244: TL;
end;
TX = class(TObject)
  Pad: array[0..$31C-4-1] of Byte;
  F31C: TDlg;
  Pad2: array[0..$348-$320-1] of Byte;
  F348: TM;
  procedure sub_008C9DA8(Sender: TObject);
end;
implementation
function TDlg.dep_0043F5B8: AnsiString; begin end;
procedure TX.sub_008C9DA8(Sender: TObject);
var B: Boolean;
begin
  B := F31C.Execute;
  if B then
    F348.F244.SaveToFile(F31C.dep_0043F5B8);
  B := B;
end;
end.
