unit frmSecondViewer;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, OSWWin32Viewer, OSWObjects,
  XCamera, XProject;

type
  TFormSecondViewer = class;

  TXSecondSceneViewer = class(TOSWSceneViewer)
  private
    FFormViewer: TFormSecondViewer;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
  public
    property FormViewer: TFormSecondViewer read FFormViewer write FFormViewer;
  end;

  TFormSecondViewer = class(TForm)
    PopupMenu: TPopupMenu;
    MenuItemCameras: TMenuItem;
    MenuItemCameraMain: TMenuItem;
    MenuItemCameraSecond: TMenuItem;
    N1: TMenuItem;
    SecondCopyfromMain1: TMenuItem;
    procedure FormResize(Sender: TObject);
    procedure MenuItemCameraMainClick(Sender: TObject);
    procedure MenuItemCameraSecondClick(Sender: TObject);
    procedure PopupMenuPopup(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SecondCopyfromMain1Click(Sender: TObject);
  private
    FViewer: TXSecondSceneViewer;
    FCameraTarget: TOSWDummyCube;
    FSecondCamera: TXCamera;
    FProject: TXProject;
    FCamera: TXCamera;
    FDeltaY: Integer;
    FDeltaX: Integer;
    FMousePos: TPoint;
    FMouseDownPos: TPoint;
    function SetupViewer: Boolean;
    function GetSecondCamera: TXCamera;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property SecondCamera: TXCamera read GetSecondCamera;
  end;

function FormSecondViewer(AProject: TXProject): TFormSecondViewer;
function IsCreatedFormSecondViewer: Boolean;
procedure ReleaseFormSecondViewer;

implementation

procedure TXSecondSceneViewer.WMPaint(var Message: TWMPaint); {@00730FB4}
begin
end;

procedure TFormSecondViewer.FormResize(Sender: TObject); {@00730960}
begin
end;

procedure TFormSecondViewer.MenuItemCameraMainClick(Sender: TObject); {@00730A00}
begin
end;

procedure TFormSecondViewer.MenuItemCameraSecondClick(Sender: TObject); {@00730A54}
begin
end;

procedure TFormSecondViewer.PopupMenuPopup(Sender: TObject); {@00730998}
begin
end;

procedure TFormSecondViewer.FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00730B94}
begin
end;

procedure TFormSecondViewer.FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@00730BC4}
begin
end;

procedure TFormSecondViewer.FormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00730E7C}
begin
end;

procedure TFormSecondViewer.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); {@00730ED8}
begin
end;

procedure TFormSecondViewer.FormClose(Sender: TObject; var Action: TCloseAction); {@00730FB0}
begin
end;

procedure TFormSecondViewer.SecondCopyfromMain1Click(Sender: TObject); {@00730A80}
begin
end;

function TFormSecondViewer.SetupViewer: Boolean; {@00730730}
begin
end;

function TFormSecondViewer.GetSecondCamera: TXCamera; {@00730B18}
begin
end;

constructor TFormSecondViewer.Create(AOwner: TComponent); {@007306AC}
begin
end;

destructor TFormSecondViewer.Destroy; {@007306E4}
begin
end;

function FormSecondViewer(AProject: TXProject): TFormSecondViewer; {@00730644}
begin
end;

function IsCreatedFormSecondViewer: Boolean; {@00730684}
begin
end;

procedure ReleaseFormSecondViewer; {@00730690}
begin
end;

end.
