unit frmAboutBox;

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

uses
  OSWCrossPlatform, OSWApplicationFileIO, OSWGraphicsFormats;

{$R *.dfm}

function FormAboutBox(Project: TXProject): TAboutBox;
begin
  if not Assigned(vAboutBox) then
    vAboutBox := TAboutBox.Create(nil);
  if Assigned(Project) then
  begin
    vAboutBox.Version.Caption := 'Map Version : ' + Project.Version;
    vAboutBox.Build.Caption := 'Build Version : ' + cBuildVersion;
    vAboutBox.MemoryUsed.Caption := 'Memory used : ';
    vAboutBox.ProcessMemory.Caption := 'Process memory : ' + Int64ToKStringFormatted(OSWCrossPlatform.ProcessMemory);
  end;
  Result := vAboutBox;
end;

procedure ReleaseAboutBox;
begin
  if Assigned(vAboutBox) then
  begin
    vAboutBox.Free;
    vAboutBox := nil;
  end;
end;

procedure TAboutBox.ProductNameClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'http://cossacks3.com/', nil, nil, SW_SHOWNORMAL);
end;

procedure TAboutBox.FormClick(Sender: TObject);
begin
  Close;
end;

procedure TAboutBox.ProductNameMouseEnter(Sender: TObject);
begin
  ProductName.Font.Color := clBlue;
end;

procedure TAboutBox.ProductNameMouseLeave(Sender: TObject);
begin
  ProductName.Font.Color := clBlack;
end;

procedure TAboutBox.FormCreate(Sender: TObject);
const
  cLogoFileName = '.\data\images\logo.bmp';
begin
  try
    if FileStreamExists(cLogoFileName) then
      TOSWGraphicFormats.LoadPictureFromFileStream(cLogoFileName, ProgramIcon.Picture);
  finally
  end;
end;

initialization

finalization
  ReleaseAboutBox;

end.
