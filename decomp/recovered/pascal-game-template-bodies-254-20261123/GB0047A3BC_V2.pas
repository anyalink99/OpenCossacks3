unit GB0047A3BC_V2;
interface
uses Windows, Classes;
const
  crDrag        = -12;
  crSqlWait     = -17;
  crHandPoint   = -21;
type
  TCursor = -32768..32767;
  PCursorRec = ^TCursorRec;
  TCursorRec = record
    Next: PCursorRec;
    Index: Integer;
    Handle: HCURSOR;
  end;

  { Forms.TScreen: its fields in declaration order up to FDefaultCursor }
  TScreen = class(TComponent)
  private
    FFonts: TStrings;
    FImes: TStrings;
    FDefaultIme: string;
    FDefaultKbLayout: HKL;
    FPixelsPerInch: Integer;
    FCursor: TCursor;
    FCursorCount: Integer;
    FForms: TList;
    FCustomForms: TList;
    FDataModules: TList;
    FMonitors: TList;
    FCursorList: PCursorRec;
    FDefaultCursor: HCURSOR;
  public
    procedure DestroyCursors;
  end;
function dep_004088AC(hCursor: HICON): BOOL; stdcall;
function dep_00408C1C(hInstance: HINST; lpCursorName: PAnsiChar): HCURSOR; stdcall;
implementation
function dep_004088AC(hCursor: HICON): BOOL; stdcall;
begin
end;
function dep_00408C1C(hInstance: HINST; lpCursorName: PAnsiChar): HCURSOR; stdcall;
begin
end;
procedure TScreen.DestroyCursors;
var
  P, Next: PCursorRec;
  Hdl: THandle;
begin
  P := FCursorList;
  while P <> nil do
  begin
    if ((P^.Index >= crSqlWait) and (P^.Index <= crDrag)) or
      (P^.Index = crHandPoint) or (P^.Index > 0) then
      dep_004088AC(P^.Handle);
    Next := P^.Next;
    Dispose(P);
    P := Next;
  end;
  Hdl := dep_00408C1C(0, IDC_ARROW);
  if Hdl <> FDefaultCursor then
    dep_004088AC(FDefaultCursor);
end;
end.
