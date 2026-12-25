unit frmMapInfo;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TFormMapInfo = class(TForm)
    Memo: TMemo;
    ButtonRefresh: TButton;
    procedure ButtonRefreshClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure GetBaseInfo;
  public
    procedure SetProject(AProject: TXProject);
  end;

function FormMapInfo(AProject: TXProject): TFormMapInfo;

implementation

procedure TFormMapInfo.ButtonRefreshClick(Sender: TObject); {@007351C8}
begin
end;

procedure TFormMapInfo.GetBaseInfo; {@00734568}
begin
end;

procedure TFormMapInfo.SetProject(AProject: TXProject); {@007343C8}
begin
end;

function FormMapInfo(AProject: TXProject): TFormMapInfo; {@00734394}
begin
end;

end.
