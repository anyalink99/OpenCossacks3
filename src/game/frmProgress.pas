unit frmProgress;

interface

uses ComCtrls, Forms;

type
  TProgressForm = class(TForm) // @size $2FC
  published
    ProgressBarMain: TProgressBar; // @offset $2F8
  public
    function GetProgress: Single; // @unbound
    procedure SetProgress(Value: Single); // @addr $8E9398
  end;

var
  vProgressForm: TProgressForm; // @addr $906058

function ProgressForm: TProgressForm; // @addr $8E9374
procedure ReleaseProgressForm; // @addr $8E9358

implementation

{$R *.dfm}

{ @routine $8E9358 ReleaseProgressForm }
procedure ReleaseProgressForm;
begin
  if Assigned(vProgressForm) then
  begin
    vProgressForm.Free;
    vProgressForm := nil;
  end;
end;
{ @end $8E9358 }

{ @routine $8E9374 ProgressForm }
function ProgressForm: TProgressForm;
begin
  if not Assigned(vProgressForm) then
    vProgressForm := TProgressForm.Create(nil);
  Result := vProgressForm;
end;
{ @end $8E9374 }

{ @routine $8E9398 TProgressForm_SetProgress }
procedure TProgressForm.SetProgress(Value: Single);
begin
  ProgressBarMain.Position := Round(Value * ProgressBarMain.Max);
end;
{ @end $8E9398 }

function TProgressForm.GetProgress: Single;
begin
  Result := ProgressBarMain.Position / ProgressBarMain.Max;
end;

// @unit-initialization $8E9404
// @unit-finalization $8E93CC
initialization

finalization
  ReleaseProgressForm;

end.
