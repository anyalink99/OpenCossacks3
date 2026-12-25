unit frmArrowBrush;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ExtDlgs, ExtCtrls,
  XArrowBrush;

type
  TFormArrowBrush = class(TForm)
    LabelArrowWidth: TLabel;
    EditArrowWidth: TEdit;
    LabelArrowHeight: TLabel;
    EditArrowHeight: TEdit;
    LabelArrowThickBase: TLabel;
    EditArrowThickBase: TEdit;
    ButtonLineOption: TButton;
    SpeedButtonStayOnTop: TSpeedButton;
    EditArrowThickTop: TEdit;
    LabelArrowThickTop: TLabel;
    EditArrowThickMiddle: TEdit;
    LabelArrowThickMiddle: TLabel;
    LabelArrowOffsetBase: TLabel;
    EditArrowOffsetBase: TEdit;
    LabelArrowOffsetTop: TLabel;
    EditArrowOffsetTop: TEdit;
    CheckBoxArrowProcedural: TCheckBox;
    OpenPictureDialog: TOpenPictureDialog;
    LabelArrowMaterialWidth: TLabel;
    EditArrowMaterialWidth: TEdit;
    SpeedButtonLoadFromFile: TSpeedButton;
    SpeedButtonSaveToFile: TSpeedButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    BevelSetup: TBevel;
    LabelArrowMaterialName: TLabel;
    EditArrowMaterialName: TEdit;
    procedure ButtonLineOptionClick(Sender: TObject);
    procedure EditArrowWidthChange(Sender: TObject);
    procedure EditArrowHeightChange(Sender: TObject);
    procedure EditArrowThickBaseChange(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure EditArrowThickTopChange(Sender: TObject);
    procedure EditArrowThickMiddleChange(Sender: TObject);
    procedure EditArrowOffsetBaseChange(Sender: TObject);
    procedure EditArrowOffsetTopChange(Sender: TObject);
    procedure EditArrowWidthKeyPress(Sender: TObject; var Key: Char);
    procedure CheckBoxArrowProceduralClick(Sender: TObject);
    procedure EditArrowMaterialWidthChange(Sender: TObject);
    procedure SpeedButtonSaveToFileClick(Sender: TObject);
    procedure SpeedButtonLoadFromFileClick(Sender: TObject);
    procedure EditArrowMaterialNameChange(Sender: TObject);
  private
    FArrowBrush: TXArrowBrush;
    FModified: Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetArrowBrush(Value: TXArrowBrush);
    procedure DisableArrowBrush;
    procedure EnableArrowBrush;
    property ArrowBrush: TXArrowBrush read FArrowBrush write SetArrowBrush;
    property Modified: Boolean read FModified write FModified;
  end;

function FormArrowBrush: TFormArrowBrush;

implementation

procedure TFormArrowBrush.ButtonLineOptionClick(Sender: TObject); {@00718268}
begin
end;

procedure TFormArrowBrush.EditArrowWidthChange(Sender: TObject); {@007180F4}
begin
end;

procedure TFormArrowBrush.EditArrowHeightChange(Sender: TObject); {@00718170}
begin
end;

procedure TFormArrowBrush.EditArrowThickBaseChange(Sender: TObject); {@007181EC}
begin
end;

procedure TFormArrowBrush.SpeedButtonStayOnTopClick(Sender: TObject); {@007182A0}
begin
end;

procedure TFormArrowBrush.EditArrowThickTopChange(Sender: TObject); {@007182C0}
begin
end;

procedure TFormArrowBrush.EditArrowThickMiddleChange(Sender: TObject); {@0071833C}
begin
end;

procedure TFormArrowBrush.EditArrowOffsetBaseChange(Sender: TObject); {@007183B8}
begin
end;

procedure TFormArrowBrush.EditArrowOffsetTopChange(Sender: TObject); {@00718434}
begin
end;

procedure TFormArrowBrush.EditArrowWidthKeyPress(Sender: TObject; var Key: Char); {@007184B0}
begin
end;

procedure TFormArrowBrush.CheckBoxArrowProceduralClick(Sender: TObject); {@007184C4}
begin
end;

procedure TFormArrowBrush.EditArrowMaterialWidthChange(Sender: TObject); {@007184F4}
begin
end;

procedure TFormArrowBrush.SpeedButtonSaveToFileClick(Sender: TObject); {@00718570}
begin
end;

procedure TFormArrowBrush.SpeedButtonLoadFromFileClick(Sender: TObject); {@007185DC}
begin
end;

procedure TFormArrowBrush.EditArrowMaterialNameChange(Sender: TObject); {@00718654}
begin
end;

constructor TFormArrowBrush.Create(AOwner: TComponent); {@00717930}
begin
end;

destructor TFormArrowBrush.Destroy; {@0071797C}
begin
end;

procedure TFormArrowBrush.SetArrowBrush(Value: TXArrowBrush); {@007179A4}
begin
end;

procedure TFormArrowBrush.DisableArrowBrush; {@007179C8}
begin
end;

procedure TFormArrowBrush.EnableArrowBrush; {@00717C0C}
begin
end;

function FormArrowBrush: TFormArrowBrush; {@0071790C}
begin
end;

end.
