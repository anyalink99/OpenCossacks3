unit OSWTextureImageEditors;

interface

uses OSWTexture;

type
  TOSWBlankTIE = class(TOSWTextureImageEditor) // @size $04
  public
    class function Edit(Image: TOSWTextureImage): Boolean; override; // @addr $4E6918 @slot $00
  end;

  TOSWPersistentTIE = class(TOSWTextureImageEditor) // @size $04
  public
    class function Edit(Image: TOSWTextureImage): Boolean; override; // @addr $4E6AB0 @slot $00
  end;

  TOSWPicFileTIE = class(TOSWTextureImageEditor) // @size $04
  public
    class function Edit(Image: TOSWTextureImage): Boolean; override; // @addr $4E6B18 @slot $00
  end;

procedure InformationDlg(const Message: AnsiString); // @addr $4E6810
function InputDlg(const Caption, Prompt, Default: AnsiString): AnsiString; // @addr $4E6818
function QuestionDlg(const Message: AnsiString): Boolean; // @unbound
function SavePictureDialog(var FileName: AnsiString; const Title: AnsiString): Boolean; // @unbound
function OpenPictureDialog(var FileName: AnsiString; const Title: AnsiString): Boolean; // @addr $4E683C

implementation

uses Controls, Dialogs, ExtDlgs, Forms, SysUtils;

{ @routine $4E6810 InformationDlg }
procedure InformationDlg(const Message: AnsiString);
begin
  ShowMessage(Message);
end;
{ @end $4E6810 }

function QuestionDlg(const Message: AnsiString): Boolean;
begin
  Result := MessageDlg(Message, mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

{ @routine $4E6818 InputDlg }
function InputDlg(const Caption, Prompt, Default: AnsiString): AnsiString;
begin
  Result := InputBox(Caption, Prompt, Default);
end;
{ @end $4E6818 }

function SavePictureDialog(var FileName: AnsiString; const Title: AnsiString): Boolean;
var
  Dialog: TSavePictureDialog;
begin
  Dialog := TSavePictureDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if Title <> '' then Dialog.Title := Title;
    Dialog.FileName := FileName;
    Result := Dialog.Execute;
    if Result then FileName := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;

{ @routine $4E683C OpenPictureDialog }
function OpenPictureDialog(var FileName: AnsiString; const Title: AnsiString): Boolean;
var
  Dialog: TOpenPictureDialog;
begin
  Dialog := TOpenPictureDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if Title <> '' then Dialog.Title := Title;
    Dialog.FileName := FileName;
    Result := Dialog.Execute;
    if Result then FileName := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;
{ @end $4E683C }

{ @routine $4E6918 TOSWBlankTIE_Edit }
class function TOSWBlankTIE.Edit(Image: TOSWTextureImage): Boolean;
var
  Separator: Integer;
  Value: AnsiString;
  Blank: TOSWBlankImage;
begin
  Blank := Image as TOSWBlankImage;
  Value := InputDlg('Blank Image', 'Enter size', Format('%d x %d', [Blank.GetWidth, Blank.GetHeight]));
  Separator := Pos('x', Value);
  if Separator > 0 then
  begin
    Blank.SetWidth(StrToIntDef(Trim(Copy(Value, 1, Separator - 1)), 256));
    Blank.SetHeight(StrToIntDef(Trim(Copy(Value, Separator + 1, MaxInt)), 256));
    Result := True;
  end
  else
  begin
    InformationDlg('Invalid size');
    Result := False;
  end;
end;
{ @end $4E6918 }

{ @routine $4E6AB0 TOSWPersistentTIE_Edit }
class function TOSWPersistentTIE.Edit(Image: TOSWTextureImage): Boolean;
var
  FileName: AnsiString;
begin
  FileName := '';
  Result := OpenPictureDialog(FileName, '');
  if Result then
  begin
    Image.LoadFromFile(FileName);
    Image.NotifyChange(Image);
  end;
end;
{ @end $4E6AB0 }

{ @routine $4E6B18 TOSWPicFileTIE_Edit }
class function TOSWPicFileTIE.Edit(Image: TOSWTextureImage): Boolean;
var
  FileName: AnsiString;
  Picture: TOSWPicFileImage;
begin
  Picture := Image as TOSWPicFileImage;
  FileName := InputDlg('PicFile Image', 'Enter filename', Picture.PictureFileName);
  Result := Picture.PictureFileName <> FileName;
  if Result then Picture.PictureFileName := FileName;
end;
{ @end $4E6B18 }

// @unit-initialization $4E6C14
// @unit-finalization $4E6BC4
initialization
  RegisterOSWTextureImageEditor(TOSWBlankImage, TOSWBlankTIE);
  RegisterOSWTextureImageEditor(TOSWPersistentImage, TOSWPersistentTIE);
  RegisterOSWTextureImageEditor(TOSWPicFileImage, TOSWPicFileTIE);
finalization
  UnregisterOSWTextureImageEditor(TOSWBlankTIE);
  UnregisterOSWTextureImageEditor(TOSWPersistentTIE);
  UnregisterOSWTextureImageEditor(TOSWPicFileTIE);
end.
