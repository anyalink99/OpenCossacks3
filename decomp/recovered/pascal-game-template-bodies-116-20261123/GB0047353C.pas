//SYM EnableTaskWindows
unit GB0047353C;
interface
type
  PTaskWindow = ^TTaskWindow;
  TTaskWindow = record
    Next: PTaskWindow;
    Window: LongWord;
  end;
function dep_00408BE4(hWnd: LongWord): LongBool; stdcall;
function dep_0040893C(hWnd: LongWord; bEnable: LongBool): LongBool; stdcall;
procedure EnableTaskWindows(WindowList: Pointer);
implementation
function dep_00408BE4(hWnd: LongWord): LongBool; stdcall; begin Result := False; end;
function dep_0040893C(hWnd: LongWord; bEnable: LongBool): LongBool; stdcall; begin Result := False; end;
procedure EnableTaskWindows(WindowList: Pointer);
var
  P: PTaskWindow;
begin
  while WindowList <> nil do
  begin
    P := WindowList;
    if dep_00408BE4(P^.Window) then dep_0040893C(P^.Window, True);
    WindowList := P^.Next;
    Dispose(P);
  end;
  if False then begin WindowList := @WindowList; P := @P; end;
end;
end.
