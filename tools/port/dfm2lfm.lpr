program dfm2lfm;
{ Converts the game's binary form resources (TPF0, extracted to .local/port/dfm/*.dfm by gen_lfm.py) to text with
  ObjectBinaryToText, and prints, for each object and property, whether the LCL class that the port uses for it
  has a published property of that name. gen_lfm.py reads the report and writes port/forms/<Form>.lfm.

  usage: dfm2lfm <in.dfm> <out.txt>      convert one resource to text
         dfm2lfm --check <Class> <Prop>... one line per property: "<Class>.<Prop> ok|missing|noclass" }

{$mode delphi}{$H+}

uses
  Interfaces, Classes, SysUtils, TypInfo, Controls, StdCtrls, ExtCtrls, ComCtrls, Buttons, Forms, Menus, Grids,
  Dialogs, ExtDlgs, ColorBox, ActnList, StdActns, ImgList, CheckLst, Spin, ValEdit, AppEvnts,
  TntStdCtrls, TntButtons, TntComCtrls, TntForms, SynEdit, SynHighlighterPas;

procedure Convert(const InName, OutName: string);
var
  I, O: TFileStream;
begin
  I := TFileStream.Create(InName, fmOpenRead or fmShareDenyNone);
  O := TFileStream.Create(OutName, fmCreate);
  try
    ObjectBinaryToText(I, O);
  finally
    O.Free;
    I.Free;
  end;
end;

function FindClassByName(const N: string): TPersistentClass;
begin
  Result := GetClass(N);
end;

function CheckPath(C: TClass; const Path: string): string;
var
  P: PPropInfo;
  Head, Rest: string;
  K: Integer;
begin
  K := Pos('.', Path);
  if K > 0 then
  begin
    Head := Copy(Path, 1, K - 1);
    Rest := Copy(Path, K + 1, MaxInt);
  end
  else
  begin
    Head := Path;
    Rest := '';
  end;
  P := GetPropInfo(C, Head);
  if P = nil then
    Exit('missing');
  if Rest = '' then
    Exit('ok');
  if P^.PropType^.Kind <> tkClass then
    Exit('ok');
  Result := CheckPath(GetTypeData(P^.PropType)^.ClassType, Rest);
end;

type
  TLoadCheck = class
    Errors: TStringList;
    procedure FindMethod(Reader: TReader; const MethodName: string; var Address: Pointer; var Error: Boolean);
    procedure ReaderError(Reader: TReader; const Message: string; var Handled: Boolean);
    procedure FindClass(Reader: TReader; const AClassName: string; var ComponentClass: TComponentClass);
  end;

procedure TLoadCheck.FindMethod(Reader: TReader; const MethodName: string; var Address: Pointer; var Error: Boolean);
begin
  Address := nil;   { event handlers belong to the form unit; only the layout is checked here }
  Error := False;
end;

procedure TLoadCheck.ReaderError(Reader: TReader; const Message: string; var Handled: Boolean);
begin
  Errors.Add(Message);
  Handled := True;
end;

procedure TLoadCheck.FindClass(Reader: TReader; const AClassName: string; var ComponentClass: TComponentClass);
begin
  if ComponentClass = nil then
    Errors.Add('unknown class ' + AClassName);
end;

{ --load <file.lfm>: stream the text form into a TForm (root class replaced) and print every reader error }
procedure LoadCheck(const FileName: string);
var
  T, B: TMemoryStream;
  R: TReader;
  F: TForm;
  L: TLoadCheck;
begin
  L := TLoadCheck.Create;
  L.Errors := TStringList.Create;
  T := TMemoryStream.Create;
  B := TMemoryStream.Create;
  try
    T.LoadFromFile(FileName);
    ObjectTextToBinary(T, B);
    B.Position := 0;
    F := TForm.CreateNew(nil);
    R := TReader.Create(B, 4096);
    try
      R.OnFindMethod := L.FindMethod;
      R.OnError := L.ReaderError;
      R.OnFindComponentClass := L.FindClass;
      try
        R.ReadRootComponent(F);
      except
        on E: Exception do
          L.Errors.Add('exception: ' + E.Message);
      end;
    finally
      R.Free;
    end;
    if L.Errors.Count = 0 then
      WriteLn('load ok')
    else
      WriteLn(L.Errors.Text);
  finally
    B.Free;
    T.Free;
  end;
end;

var
  K: Integer;
  C: TPersistentClass;
begin
  RegisterClasses([TForm, TFrame, TLabel, TEdit, TMemo, TButton, TCheckBox, TRadioButton, TListBox, TComboBox,
    TScrollBar, TGroupBox, TRadioGroup, TPanel, TImage, TShape, TBevel, TTimer, TPaintBox, TSplitter, TScrollBox,
    TPageControl, TTabSheet, TTreeView, TListView, TProgressBar, TTrackBar, TStatusBar, TToolBar, TToolButton,
    TUpDown, TSpeedButton, TBitBtn, TMainMenu, TPopupMenu, TMenuItem,
    TStringGrid, TDrawGrid, TOpenDialog, TSaveDialog, TColorDialog, TFontDialog, TOpenPictureDialog,
    TSavePictureDialog, TActionList, TAction, TImageList, TCheckListBox, TSpinEdit, TValueListEditor, TTabControl,
    TApplicationEvents, TTntEdit, TTntLabel, TTntButton, TTntComboBox, TTntMemo, TTntListBox, TTntCheckBox,
    TTntSpeedButton, TTntBitBtn, TTntTabSheet, TTntPageControl, TTntForm, TSynEdit, TSynPasSyn, TStaticText,
    TLabeledEdit, TColorBox, THeaderControl, TControlBar, TFlowPanel, TFindDialog, TReplaceDialog]);
  if (ParamCount = 2) and (ParamStr(1) = '--load') then
  begin
    Application.Initialize;
    LoadCheck(ParamStr(2));
  end
  else if (ParamCount >= 2) and (ParamStr(1) = '--check') then
  begin
    C := FindClassByName(ParamStr(2));
    for K := 3 to ParamCount do
      if C = nil then
        WriteLn(ParamStr(2), '.', ParamStr(K), ' noclass')
      else
        WriteLn(ParamStr(2), '.', ParamStr(K), ' ', CheckPath(C, ParamStr(K)));
  end
  else if ParamCount = 2 then
    Convert(ParamStr(1), ParamStr(2))
  else
    WriteLn('usage: dfm2lfm <in.dfm> <out.txt> | --check <Class> <Prop>...');
end.
