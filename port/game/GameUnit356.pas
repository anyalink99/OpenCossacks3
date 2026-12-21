unit GameUnit356;
{$I oc3.inc}

{ Texture image editors of the native segment _Unit356 (unit name GameUnit356 as given by unit_names.json; note:
  port/decl/OSWTextureImageEditors.pas describes the same segment and the same three classes). Three editor
  classes (VMTs 0x4E6738, 0x4E6798, 0x4E67FC, no own fields) and the editor registration of the unit
  initialization. Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. }

interface

uses
  SysUtils, Dialogs, ExtDlgs, Forms, OSWTexture;

type
  TOSWBlankTIE = class(TOSWTextureImageEditor)
  public
    class function Edit(ATexImage: TOSWTextureImage): Boolean; override;      { 0x4E6918 }
  end;

  TOSWPersistentTIE = class(TOSWTextureImageEditor)
  public
    class function Edit(ATexImage: TOSWTextureImage): Boolean; override;      { 0x4E6AB0 }
  end;

  TOSWPicFileTIE = class(TOSWTextureImageEditor)
  public
    class function Edit(ATexImage: TOSWTextureImage): Boolean; override;      { 0x4E6B18 }
  end;

procedure Sub_004E6810(const Msg: AnsiString);                                  { ShowMessage }
function Sub_004E6818(const ACaption, APrompt, ADefault: AnsiString): AnsiString; { InputBox }
function Sub_004E683C(var FileName: AnsiString; const Filter: AnsiString): Boolean; { open picture dialog }

implementation

uses
  D7StrFloat;

{ 0x4E6810 }
procedure Sub_004E6810(const Msg: AnsiString);
begin
  ShowMessage(Msg);
end;

{ 0x4E6818 }
function Sub_004E6818(const ACaption, APrompt, ADefault: AnsiString): AnsiString;
begin
  Result := InputBox(ACaption, APrompt, ADefault);
end;

{ 0x4E683C }
function Sub_004E683C(var FileName: AnsiString; const Filter: AnsiString): Boolean;
var
  Dialog: TOpenPictureDialog;
begin
  Dialog := TOpenPictureDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];   { set constant 0x4E6914: bits 2, 3, 12 }
    if Filter <> '' then
      Dialog.Filter := Filter;
    Dialog.FileName := FileName;
    Result := Dialog.Execute;
    if Result then
      FileName := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;

{ 0x4E6918 }
class function TOSWBlankTIE.Edit(ATexImage: TOSWTextureImage): Boolean;
var
  S: AnsiString;
  P: Integer;
  Image: TOSWBlankImage;
begin
  Image := ATexImage as TOSWBlankImage;
  S := Sub_004E6818('Blank Image', 'Enter size', Format('%d x %d', [Image.Width, Image.Height]));
  P := Pos('x', S);
  if P > 0 then
  begin
    Image.Width := D7StrToIntDef(Trim(Copy(S, 1, P - 1)), 256);
    Image.Height := D7StrToIntDef(Trim(Copy(S, P + 1, MaxInt)), 256);
    Result := True;
  end
  else
  begin
    Sub_004E6810('Invalid size');
    Result := False;
  end;
end;

{ 0x4E6AB0 }
class function TOSWPersistentTIE.Edit(ATexImage: TOSWTextureImage): Boolean;
var
  FileName: AnsiString;
begin
  FileName := '';
  Result := Sub_004E683C(FileName, '');
  if Result then
  begin
    ATexImage.LoadFromFile(FileName);       { VMT +$24 }
    ATexImage.NotifyChange(ATexImage);      { VMT +$10 }
  end;
end;

{ 0x4E6B18 }
class function TOSWPicFileTIE.Edit(ATexImage: TOSWTextureImage): Boolean;
var
  NewName: AnsiString;
  Image: TOSWPicFileImage;
begin
  Image := ATexImage as TOSWPicFileImage;
  NewName := Sub_004E6818('PicFile Image', 'Enter filename', Image.PictureFileName);
  Result := Image.PictureFileName <> NewName;
  if Result then
    Image.PictureFileName := NewName;
end;

initialization
  { 0x4E6C14 }
  OSWTexture.Sub_004E97E4(TOSWBlankImage, TOSWBlankTIE);
  OSWTexture.Sub_004E97E4(TOSWPersistentImage, TOSWPersistentTIE);
  OSWTexture.Sub_004E97E4(TOSWPicFileImage, TOSWPicFileTIE);

finalization
  { 0x4E6BC4 }
  OSWTexture.Sub_004E9830(TOSWBlankTIE);
  OSWTexture.Sub_004E9830(TOSWPersistentTIE);
  OSWTexture.Sub_004E9830(TOSWPicFileTIE);

end.
