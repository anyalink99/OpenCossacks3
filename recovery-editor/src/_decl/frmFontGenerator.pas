unit frmFontGenerator;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormFontGenerator.SpeedButtonFontClick(Sender: TObject); {@006F8E60}
begin
end;

procedure TFormFontGenerator.SpeedButtonGenCharsAlphaClick(Sender: TObject); {@006F8F30}
begin
end;

procedure TFormFontGenerator.ButtonResetClick(Sender: TObject); {@006F9060}
begin
end;

procedure TFormFontGenerator.ButtonAddGenerateClick(Sender: TObject); {@006F90EC}
begin
end;

procedure TFormFontGenerator.ButtonDoneClick(Sender: TObject); {@006F91EC}
begin
end;

procedure TFormFontGenerator.ButtonCancelClick(Sender: TObject); {@006F920C}
begin
end;

procedure TFormFontGenerator.SpeedButtonGenCharsDigitClick(Sender: TObject); {@006F9214}
begin
end;

function TFormFontGenerator.DoExec: TOSWWindowsBitmapFont; {@006F8D18}
begin
end;

class function TFormFontGenerator.Execute: TOSWWindowsBitmapFont; {@006F8E30}
begin
end;

end.
