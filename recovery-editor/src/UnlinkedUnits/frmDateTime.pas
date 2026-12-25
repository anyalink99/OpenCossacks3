unit frmDateTime;

{ The editor never opens this form, so the linker kept only its release. }

interface

uses
  Forms;

type
  TFormDateTime = class(TForm)
  end;

procedure ReleaseFormDateTime;

implementation

var
  Form: TFormDateTime;

procedure ReleaseFormDateTime;
begin
  if Form <> nil then
  begin
    Form.Free;
    Form := nil;
  end;
end;

initialization

finalization
  ReleaseFormDateTime;

end.
