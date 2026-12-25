unit frmCollisionMask;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Grids,
  XCollisionMask;

type
  TFormCollisionMask = class(TForm)
    StringGridCollisionMask: TStringGrid;
    GroupBoxMaskSize: TGroupBox;
    LabelCollisionMaskWidth: TLabel;
    LabelCollisionMaskHeight: TLabel;
    EditCollisionMaskWidth: TEdit;
    EditCollisionMaskHeight: TEdit;
    UpDownCollisionMaskWidth: TUpDown;
    UpDownCollisionMaskHeight: TUpDown;
    ButtonClear: TButton;
    ButtonClose: TButton;
    procedure UpDownCollisionMaskWidthClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownCollisionMaskHeightClick(Sender: TObject; Button: TUDBtnType);
    procedure StringGridCollisionMaskSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure ButtonClearClick(Sender: TObject);
    procedure ButtonCloseClick(Sender: TObject);
  private
    FClassCollisionMask: TXCollisionMask;
    FModified: Boolean;
    procedure RefreshCollisionMask;
    procedure SetClassCollisionMask(Value: TXCollisionMask);
  public
    property ClassCollisionMask: TXCollisionMask read FClassCollisionMask write SetClassCollisionMask;
    property Modified: Boolean read FModified write FModified;
  end;

var
  vFormCollisionMask: TFormCollisionMask;

function FormCollisionMask: TFormCollisionMask;
procedure ReleaseFormCollisionMask;

implementation

procedure TFormCollisionMask.UpDownCollisionMaskWidthClick(Sender: TObject; Button: TUDBtnType); {@0066A81C}
begin
end;

procedure TFormCollisionMask.UpDownCollisionMaskHeightClick(Sender: TObject; Button: TUDBtnType); {@0066A850}
begin
end;

procedure TFormCollisionMask.StringGridCollisionMaskSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean); {@0066A884}
begin
end;

procedure TFormCollisionMask.ButtonClearClick(Sender: TObject); {@0066A8C8}
begin
end;

procedure TFormCollisionMask.ButtonCloseClick(Sender: TObject); {@0066A8EC}
begin
end;

procedure TFormCollisionMask.RefreshCollisionMask; {@0066A70C}
begin
end;

procedure TFormCollisionMask.SetClassCollisionMask(Value: TXCollisionMask); {@0066A7D0}
begin
end;

function FormCollisionMask: TFormCollisionMask; {@0066A6CC}
begin
end;

procedure ReleaseFormCollisionMask; {@0066A6F0}
begin
end;

end.
