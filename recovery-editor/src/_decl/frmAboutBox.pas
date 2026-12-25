unit frmAboutBox;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ShellAPI,
  XProject;

type
  TAboutBox = class(TForm)
    ProgramIcon: TImage;
    Build: TLabel;
    Version: TLabel;
    ProductName: TLabel;
    MemoryUsed: TLabel;
    ProcessMemory: TLabel;
    procedure ProductNameClick(Sender: TObject);
    procedure FormClick(Sender: TObject);
    procedure ProductNameMouseEnter(Sender: TObject);
    procedure ProductNameMouseLeave(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  end;

function FormAboutBox(Project: TXProject): TAboutBox;
procedure ReleaseAboutBox;

var
  vAboutBox: TAboutBox;

implementation

procedure TAboutBox.ProductNameClick(Sender: TObject); {@006FE388}
begin
end;

procedure TAboutBox.FormClick(Sender: TObject); {@006FE3CC}
begin
end;

procedure TAboutBox.ProductNameMouseEnter(Sender: TObject); {@006FE3D4}
begin
end;

procedure TAboutBox.ProductNameMouseLeave(Sender: TObject); {@006FE3E8}
begin
end;

procedure TAboutBox.FormCreate(Sender: TObject); {@006FE3FC}
begin
end;

function FormAboutBox(Project: TXProject): TAboutBox; {@006FE200}
begin
end;

procedure ReleaseAboutBox; {@006FE36C}
begin
end;

end.
