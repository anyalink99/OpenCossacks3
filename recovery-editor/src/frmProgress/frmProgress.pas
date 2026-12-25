unit frmProgress;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, ComCtrls;

type
  TProgressForm = class(TForm)
    ProgressBarMain: TProgressBar;
  public
    // Fraction is 0..1
    procedure SetProgress(Fraction: Single);
  end;

procedure ReleaseProgressForm;
function ProgressForm: TProgressForm;

implementation

{$R *.dfm}

var
  vProgressForm: TProgressForm;

procedure ReleaseProgressForm;
begin
  if vProgressForm <> nil then
  begin
    vProgressForm.Free;
    vProgressForm := nil;
  end;
end;

function ProgressForm: TProgressForm;
begin
  if vProgressForm = nil then
    vProgressForm := TProgressForm.Create(nil);
  Result := vProgressForm;
end;

procedure TProgressForm.SetProgress(Fraction: Single);
begin
  ProgressBarMain.Position := Round(ProgressBarMain.Max * Fraction);
end;

initialization

finalization
  ReleaseProgressForm;

end.
