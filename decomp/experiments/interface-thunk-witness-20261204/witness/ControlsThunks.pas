unit ControlsThunks;

{ Interface thunk witness (interface-thunk-witness-20261204, owner decision V1): Controls.TDockTree as declared by the
  Delphi 7 Controls.pas (fields, parent, IDockManager, the virtual methods in declaration order, which the native
  thunks dispatch through VMT slots), with the static IDockManager methods resolved to the dep_<VA> boundaries of the
  installed bodies that the native thunks jump to (QueryInterface/_AddRef/_Release are TInterfacedObject's bodies). }

interface

uses Windows, Messages, Classes, Graphics, Controls;

type
  TDockTree = class(TInterfacedObject, IDockManager)
  private
    FBorderWidth: Integer;
    FBrush: TBrush;
    FDockSite: TWinControl;
    FGrabberSize: Integer;
    FGrabbersOnTop: Boolean;
    FOldRect: TRect;
    FOldWndProc: TWndMethod;
    FReplacementZone: TDockZone;
    FScaleBy: Double;
    FShiftScaleOrient: TDockOrientation;
    FShiftBy: Integer;
    FSizePos: TPoint;
    FSizingDC: HDC;
    FSizingWnd: HWND;
    FSizingZone: TDockZone;
    FTopZone: TDockZone;
    FTopXYLimit: Integer;
    FUpdateCount: Integer;
    FVersion: Integer;
  protected
    function IDockManager.QueryInterface = dep_004076C8;
    function IDockManager._AddRef = dep_004076F0;
    function IDockManager._Release = dep_00407704;
    procedure IDockManager.BeginUpdate = dep_004949B0;
    procedure IDockManager.EndUpdate = dep_004949B4;
    procedure IDockManager.GetControlBounds = dep_00494AA0;
    procedure IDockManager.SetReplacingControl = dep_00496110;
    function dep_004076C8(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_004076F0: Integer; stdcall;
    function dep_00407704: Integer; stdcall;
    procedure dep_004949B0;
    procedure dep_004949B4;
    procedure dep_00494AA0(Control: TControl; out CtlBounds: TRect);
    procedure dep_00496110(Control: TControl);
    procedure AdjustDockRect(Control: TControl; var ARect: TRect); virtual;
    function HitTest(const MousePos: TPoint; out HTFlag: Integer): TControl; virtual;
    procedure InsertControl(Control: TControl; InsertAt: TAlign;
      DropCtl: TControl); virtual;
    procedure LoadFromStream(Stream: TStream); virtual;
    procedure PaintDockFrame(Canvas: TCanvas; Control: TControl;
      const ARect: TRect); virtual;
    procedure PositionDockRect(Client, DropCtl: TControl; DropAlign: TAlign;
      var DockRect: TRect); virtual;
    procedure RemoveControl(Control: TControl); virtual;
    procedure SaveToStream(Stream: TStream); virtual;
    procedure ResetBounds(Force: Boolean); virtual;
  public
    constructor Create(DockSite: TWinControl); virtual;
    procedure PaintSite(DC: HDC); virtual;
  end;

implementation

function TDockTree.dep_004076C8(const IID: TGUID; out Obj): HResult; begin end;
function TDockTree.dep_004076F0: Integer; begin end;
function TDockTree.dep_00407704: Integer; begin end;
procedure TDockTree.dep_004949B0; begin end;
procedure TDockTree.dep_004949B4; begin end;
procedure TDockTree.dep_00494AA0(Control: TControl; out CtlBounds: TRect); begin end;
procedure TDockTree.dep_00496110(Control: TControl); begin end;
procedure TDockTree.AdjustDockRect(Control: TControl; var ARect: TRect); begin end;
function TDockTree.HitTest(const MousePos: TPoint; out HTFlag: Integer): TControl; begin end;
procedure TDockTree.InsertControl(Control: TControl; InsertAt: TAlign; DropCtl: TControl); begin end;
procedure TDockTree.LoadFromStream(Stream: TStream); begin end;
procedure TDockTree.PaintDockFrame(Canvas: TCanvas; Control: TControl; const ARect: TRect); begin end;
procedure TDockTree.PositionDockRect(Client, DropCtl: TControl; DropAlign: TAlign; var DockRect: TRect); begin end;
procedure TDockTree.RemoveControl(Control: TControl); begin end;
procedure TDockTree.SaveToStream(Stream: TStream); begin end;
procedure TDockTree.ResetBounds(Force: Boolean); begin end;
constructor TDockTree.Create(DockSite: TWinControl); begin end;
procedure TDockTree.PaintSite(DC: HDC); begin end;

end.
