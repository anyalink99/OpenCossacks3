unit frmFontGenerator;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Buttons, Spin,
  OSWWindowsFont;

type
  TFormFontGenerator = class(TForm)
    FontDialog: TFontDialog;
    LabelMaxChar: TLabel;
    SpinEditMaxChar: TSpinEdit;
    LabelCharsList: TLabel;
    EditCharsList: TEdit;
    ButtonAddGenerate: TButton;
    LabelFixWidth: TLabel;
    SpinEditFixWidth: TSpinEdit;
    LabelFixHeight: TLabel;
    SpinEditFixHeight: TSpinEdit;
    SpeedButtonGenCharsAlpha: TSpeedButton;
    ButtonReset: TButton;
    EditFromChar: TEdit;
    EditToChar: TEdit;
    SpeedButtonFont: TSpeedButton;
    Bevel1: TBevel;
    ButtonDone: TButton;
    ButtonCancel: TButton;
    Panel1: TPanel;
    ImageBitmapFont: TImage;
    SpeedButtonGenCharsDigit: TSpeedButton;
    SpinEditFromChar: TSpinEdit;
    SpinEditToChar: TSpinEdit;
    LabelOffsetX: TLabel;
    EditCharX: TEdit;
    LabelCharY: TLabel;
    EditCharY: TEdit;
    procedure SpeedButtonFontClick(Sender: TObject);
    procedure SpeedButtonGenCharsAlphaClick(Sender: TObject);
    procedure ButtonResetClick(Sender: TObject);
    procedure ButtonAddGenerateClick(Sender: TObject);
    procedure ButtonDoneClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
    procedure SpeedButtonGenCharsDigitClick(Sender: TObject);
  private
    FFont: TOSWWindowsBitmapFont;
    FDone: Boolean;
    function DoExec: TOSWWindowsBitmapFont;
  public
    class function Execute: TOSWWindowsBitmapFont;
  end;

implementation

{$R *.dfm}

function TFormFontGenerator.DoExec: TOSWWindowsBitmapFont;
begin
  FreeAndNil(FFont);
  FFont := TOSWWindowsBitmapFont.Create(nil);
  FDone := False;
  ButtonReset.Click;
  EditCharsList.Font := FontDialog.Font;
  EditCharsList.Font.Size := 8;
  EditCharsList.Font.Style := [];
  EditFromChar.Font := FontDialog.Font;
  EditFromChar.Font.Size := 8;
  EditFromChar.Font.Style := [];
  EditToChar.Font := FontDialog.Font;
  EditToChar.Font.Size := 8;
  EditToChar.Font.Style := [];
  ShowModal;
  if not FDone then
    FreeAndNil(FFont);
  Result := FFont;
end;

class function TFormFontGenerator.Execute: TOSWWindowsBitmapFont;
begin
  with TFormFontGenerator.Create(Application) do
  begin
    Result := DoExec;
    Free;
  end;
end;

procedure TFormFontGenerator.SpeedButtonFontClick(Sender: TObject);
begin
  if FontDialog.Execute then
  begin
    EditCharsList.Font := FontDialog.Font;
    EditCharsList.Font.Size := 8;
    EditCharsList.Font.Style := [];
    EditFromChar.Font := FontDialog.Font;
    EditFromChar.Font.Size := 8;
    EditFromChar.Font.Style := [];
    EditToChar.Font := FontDialog.Font;
    EditToChar.Font.Size := 8;
    EditToChar.Font.Style := [];
  end;
end;

procedure TFormFontGenerator.SpeedButtonGenCharsAlphaClick(Sender: TObject);
var
  C: Char;
begin
  if (Length(EditFromChar.Text) > 0) and (Length(EditToChar.Text) > 0) then
    for C := EditFromChar.Text[1] to EditToChar.Text[1] do
      if Pos(C, EditCharsList.Text) = 0 then
        EditCharsList.Text := EditCharsList.Text + C;
end;

procedure TFormFontGenerator.ButtonResetClick(Sender: TObject);
begin
  FFont.MaxChar := 0;
  FFont.MaxChar := StrToIntDef(SpinEditMaxChar.Text, 0);
  FFont.Material.Texture.Image.ReleaseBitmap32;
  FFont.BeginGen;
end;

procedure TFormFontGenerator.ButtonAddGenerateClick(Sender: TObject);
begin
  FFont.LoadWindowsFont(FontDialog.Font, EditCharsList.Text, StrToIntDef(SpinEditFixWidth.Text, 0),
    StrToIntDef(SpinEditFixHeight.Text, 0), StrToIntDef(EditCharX.Text, 0), StrToIntDef(EditCharY.Text, 0));
  ImageBitmapFont.Picture.Assign(FFont.Bitmap);
  ShowMessage('Done');
end;

procedure TFormFontGenerator.ButtonDoneClick(Sender: TObject);
begin
  FDone := True;
  FFont.EndGen;
  Close;
end;

procedure TFormFontGenerator.ButtonCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TFormFontGenerator.SpeedButtonGenCharsDigitClick(Sender: TObject);
var
  I, FromChar, ToChar: Integer;
  C: Byte;
begin
  FromChar := StrToIntDef(SpinEditFromChar.Text, -1);
  ToChar := StrToIntDef(SpinEditToChar.Text, -1);
  if (FromChar >= 0) and (ToChar >= FromChar) then
    for I := FromChar to ToChar do
    begin
      C := I;
      if Pos(Chr(C), EditCharsList.Text) = 0 then
        EditCharsList.Text := EditCharsList.Text + Chr(C);
    end;
end;

end.
