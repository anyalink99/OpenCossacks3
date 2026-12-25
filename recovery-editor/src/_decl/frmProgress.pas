unit frmProgress;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TProgressForm.SetProgress(Fraction: Single); {@00761CD8}
begin
end;

procedure ReleaseProgressForm; {@00761C98}
begin
end;

function ProgressForm: TProgressForm; {@00761CB4}
begin
end;

end.
