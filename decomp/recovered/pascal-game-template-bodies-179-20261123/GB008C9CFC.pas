unit GB008C9CFC;
interface
type
TDlg = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  function Execute: Boolean; virtual;
  function dep_0043F5B8: AnsiString;
end;
TLines = class(TObject)
  procedure W0; virtual;
  procedure W1; virtual;
  procedure W2; virtual;
  procedure W3; virtual;
  procedure W4; virtual;
  procedure W5; virtual;
  procedure W6; virtual;
  procedure W7; virtual;
  procedure W8; virtual;
  procedure W9; virtual;
  procedure W10; virtual;
  procedure W11; virtual;
  procedure W12; virtual;
  procedure W13; virtual;
  procedure W14; virtual;
  procedure W15; virtual;
  procedure W16; virtual;
  procedure W17; virtual;
  procedure W18; virtual;
  procedure W19; virtual;
  procedure W20; virtual;
  procedure W21; virtual;
  procedure W22; virtual;
  procedure W23; virtual;
  procedure W24; virtual;
  procedure W25; virtual;
  procedure W26; virtual;
  procedure LoadFromStream(S: TObject); virtual;
end;
TEd = class(TObject)
  Pad0: array[0..$244-5] of Byte;
  F244: TLines;
end;
TFormScriptEvaluate = class(TObject)
  Pad0: array[0..$304-5] of Byte;
  F304: TDlg;
  Pad1: array[0..$348-$308-1] of Byte;
  F348: TEd;
  procedure ActionLoadFileExecute(Sender: TObject);
end;
function dep_004C32FC(const FileName: AnsiString; Mode: Word; Rights: Integer): TObject;
implementation
procedure TDlg.V0; begin end;
procedure TDlg.V1; begin end;
procedure TDlg.V2; begin end;
procedure TDlg.V3; begin end;
procedure TDlg.V4; begin end;
procedure TDlg.V5; begin end;
procedure TDlg.V6; begin end;
procedure TDlg.V7; begin end;
procedure TDlg.V8; begin end;
procedure TDlg.V9; begin end;
procedure TDlg.V10; begin end;
procedure TDlg.V11; begin end;
procedure TDlg.V12; begin end;
procedure TDlg.V13; begin end;
procedure TDlg.V14; begin end;
function TDlg.Execute: Boolean; begin Result := False; end;
function TDlg.dep_0043F5B8: AnsiString; begin Result := ''; end;
procedure TLines.W0; begin end;
procedure TLines.W1; begin end;
procedure TLines.W2; begin end;
procedure TLines.W3; begin end;
procedure TLines.W4; begin end;
procedure TLines.W5; begin end;
procedure TLines.W6; begin end;
procedure TLines.W7; begin end;
procedure TLines.W8; begin end;
procedure TLines.W9; begin end;
procedure TLines.W10; begin end;
procedure TLines.W11; begin end;
procedure TLines.W12; begin end;
procedure TLines.W13; begin end;
procedure TLines.W14; begin end;
procedure TLines.W15; begin end;
procedure TLines.W16; begin end;
procedure TLines.W17; begin end;
procedure TLines.W18; begin end;
procedure TLines.W19; begin end;
procedure TLines.W20; begin end;
procedure TLines.W21; begin end;
procedure TLines.W22; begin end;
procedure TLines.W23; begin end;
procedure TLines.W24; begin end;
procedure TLines.W25; begin end;
procedure TLines.W26; begin end;
procedure TLines.LoadFromStream(S: TObject); begin end;
function dep_004C32FC(const FileName: AnsiString; Mode: Word; Rights: Integer): TObject; begin Result := nil; end;
procedure TFormScriptEvaluate.ActionLoadFileExecute(Sender: TObject);
var
  F: TObject;
  B: Boolean;
begin
  B := F304.Execute;
  if B then
  begin
    F := dep_004C32FC(F304.dep_0043F5B8, $40, 0);
    try
      F348.F244.LoadFromStream(F);
    finally
      F.Free;
    end;
  end;
  B := B;
end;
end.
