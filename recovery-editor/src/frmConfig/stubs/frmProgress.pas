unit frmProgress;

interface

uses
  Forms, ComCtrls;

type
  TProgressForm = class(TForm)
    ProgressBarMain: TProgressBar;
  public
    procedure SetProgress(Fraction: Single); // @00761CD8
  end;
function ProgressForm: TProgressForm; // @00761CB4

implementation

procedure TProgressForm.SetProgress(Fraction: Single); {@00761CD8}
begin
end;

function ProgressForm: TProgressForm; {@00761CB4}
begin
end;

end.
