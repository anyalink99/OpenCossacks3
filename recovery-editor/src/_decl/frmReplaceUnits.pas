unit frmReplaceUnits;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TReplaceUnitsDlg = class(TForm)
    LabelOldUnitType: TLabel;
    LabelNewUnitType: TLabel;
    ButtonOK: TButton;
    ButtonCancel: TButton;
    EditRaceNameOld: TEdit;
    LabelRaceNameOld: TLabel;
    LabelPlayerNameOld: TLabel;
    EditPlayerNameOld: TEdit;
    LabelBaseNameOld: TLabel;
    EditBaseNameOld: TEdit;
    LabelRaceNameNew: TLabel;
    EditRaceNameNew: TEdit;
    LabelBaseNameNew: TLabel;
    EditBaseNameNew: TEdit;
    LabelCustomNameOld: TLabel;
    EditCustomNameOld: TEdit;
    CheckBoxStoreDirUp: TCheckBox;
    CheckBoxStoreScale: TCheckBox;
    procedure ButtonOKClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
  private
    FProject: TXProject;
  public
    property Project: TXProject read FProject write FProject;
  end;

var
  vReplaceUnitsDlg: TReplaceUnitsDlg;

function FormReplaceUnitsDlg: TReplaceUnitsDlg;
procedure ReleaseReplaceUnitsDlg;

implementation

procedure TReplaceUnitsDlg.ButtonOKClick(Sender: TObject); {@0074A718}
begin
end;

procedure TReplaceUnitsDlg.ButtonCancelClick(Sender: TObject); {@0074AAD0}
begin
end;

function FormReplaceUnitsDlg: TReplaceUnitsDlg; {@0074A6F4}
begin
end;

procedure ReleaseReplaceUnitsDlg; {@0074A6D8}
begin
end;

end.
