unit frmStars;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XStars;

type
  TStarsForm = class(TForm)
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    CheckBoxTwinkle: TCheckBox;
    EditRadius: TEdit;
    LabelRadius: TLabel;
    UpDownRadius: TUpDown;
    EditMaxStarsCount: TEdit;
    LabelMaxStars: TLabel;
    UpDownMaxStarsCount: TUpDown;
    EditStartHour: TEdit;
    LabelStartHour: TLabel;
    UpDownStartHour: TUpDown;
    EditEndHour: TEdit;
    LabelEndHour: TLabel;
    UpDownEndHour: TUpDown;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure CheckBoxTwinkleClick(Sender: TObject);
    procedure EditRadiusChange(Sender: TObject);
    procedure EditMaxStarsCountChange(Sender: TObject);
    procedure EditStartHourChange(Sender: TObject);
    procedure EditEndHourChange(Sender: TObject);
  private
    FStars: TXStars;
    procedure SetStars(Value: TXStars);
    procedure UpdateData;
  public
    property Stars: TXStars read FStars write SetStars;
  end;

var
  vStarsForm: TStarsForm;

function StarsForm: TStarsForm;
procedure ReleaseStarsForm;

implementation

procedure TStarsForm.ButtonOpenClick(Sender: TObject); {@006E2444}
begin
end;

procedure TStarsForm.ButtonSaveClick(Sender: TObject); {@006E24B8}
begin
end;

procedure TStarsForm.ButtonSaveAsClick(Sender: TObject); {@006E24D0}
begin
end;

procedure TStarsForm.CheckBoxVisibleClick(Sender: TObject); {@006E253C}
begin
end;

procedure TStarsForm.CheckBoxActiveClick(Sender: TObject); {@006E2564}
begin
end;

procedure TStarsForm.CheckBoxTwinkleClick(Sender: TObject); {@006E258C}
begin
end;

procedure TStarsForm.EditRadiusChange(Sender: TObject); {@006E25B4}
begin
end;

procedure TStarsForm.EditMaxStarsCountChange(Sender: TObject); {@006E25E8}
begin
end;

procedure TStarsForm.EditStartHourChange(Sender: TObject); {@006E2610}
begin
end;

procedure TStarsForm.EditEndHourChange(Sender: TObject); {@006E2638}
begin
end;

procedure TStarsForm.SetStars(Value: TXStars); {@006E238C}
begin
end;

procedure TStarsForm.UpdateData; {@006E2398}
begin
end;

function StarsForm: TStarsForm; {@006E2368}
begin
end;

procedure ReleaseStarsForm; {@006E234C}
begin
end;

end.
