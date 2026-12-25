unit frmCollisionMask;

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

{$R *.dfm}

function FormCollisionMask: TFormCollisionMask;
begin
  if not Assigned(vFormCollisionMask) then
    vFormCollisionMask := TFormCollisionMask.Create(nil);
  Result := vFormCollisionMask;
end;

procedure ReleaseFormCollisionMask;
begin
  if Assigned(vFormCollisionMask) then
  begin
    vFormCollisionMask.Free;
    vFormCollisionMask := nil;
  end;
end;

procedure TFormCollisionMask.RefreshCollisionMask;
var
  I, J: Integer;
begin
  if Assigned(FClassCollisionMask) then
  begin
    StringGridCollisionMask.ColCount := FClassCollisionMask.Width;
    StringGridCollisionMask.RowCount := FClassCollisionMask.Height;
    for I := 0 to FClassCollisionMask.Height - 1 do
      for J := 0 to FClassCollisionMask.Width - 1 do
        if FClassCollisionMask.Item[I, J] then
          StringGridCollisionMask.Cells[J, I] := '*'
        else
          StringGridCollisionMask.Cells[J, I] := ' ';
  end;
end;

procedure TFormCollisionMask.SetClassCollisionMask(Value: TXCollisionMask);
begin
  FClassCollisionMask := Value;
  if Assigned(FClassCollisionMask) then
  begin
    FModified := False;
    UpDownCollisionMaskWidth.Position := FClassCollisionMask.Width;
    UpDownCollisionMaskHeight.Position := FClassCollisionMask.Height;
    RefreshCollisionMask;
  end;
end;

procedure TFormCollisionMask.UpDownCollisionMaskWidthClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FClassCollisionMask) then
  begin
    FClassCollisionMask.Width := UpDownCollisionMaskWidth.Position;
    RefreshCollisionMask;
    FModified := True;
  end;
end;

procedure TFormCollisionMask.UpDownCollisionMaskHeightClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FClassCollisionMask) then
  begin
    FClassCollisionMask.Height := UpDownCollisionMaskHeight.Position;
    RefreshCollisionMask;
    FModified := True;
  end;
end;

procedure TFormCollisionMask.StringGridCollisionMaskSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  if Assigned(FClassCollisionMask) then
  begin
    FClassCollisionMask.Item[ARow, ACol] := not FClassCollisionMask.Item[ARow, ACol];
    RefreshCollisionMask;
    FModified := True;
  end;
end;

procedure TFormCollisionMask.ButtonClearClick(Sender: TObject);
begin
  if Assigned(FClassCollisionMask) then
  begin
    FClassCollisionMask.Clear;
    RefreshCollisionMask;
    FModified := True;
  end;
end;

procedure TFormCollisionMask.ButtonCloseClick(Sender: TObject);
begin
  Close;
end;

initialization

finalization
  ReleaseFormCollisionMask;

end.
