unit GB008CF178;
interface
type
TL = class(TObject)
  procedure a0; virtual; abstract;
  procedure a1; virtual; abstract;
  procedure Assign(S: TObject); virtual; abstract;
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
  procedure SaveToFile(const S: AnsiString); virtual; abstract;
end;
TD00404544 = class(TL) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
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
  Pad: array[0..$218-4-1] of Byte;
  F218: TObject;
end;
TX = class(TObject)
  Pad: array[0..$2F8-4-1] of Byte;
  F2F8: TM;
  Pad2: array[0..$30C-$2FC-1] of Byte;
  F30C: TDlg;
  procedure sub_008CF178(Sender: TObject);
end;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
function TDlg.dep_0043F5B8: AnsiString; begin end;
procedure TX.sub_008CF178(Sender: TObject);
var L: TL; B: Boolean;
begin
  L := dep_004229D8.dep_00404544;
  L.Assign(F2F8.F218);
  B := F30C.Execute;
  if B then
    L.SaveToFile(F30C.dep_0043F5B8);
  B := B;
  L.Free;
end;
end.
