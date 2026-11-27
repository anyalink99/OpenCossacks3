//SYM TScreen.DeleteCursor
unit GB0047A434;
interface
type
  PCursorRec = ^TCursorRec;
  TCursorRec = record
    Next: PCursorRec;
    Index: Integer;
    Handle: LongWord;
  end;
  TScreen = class(TObject)
    Pad0: array[0..$5C-4-1] of Byte;
    FCursorList: PCursorRec;
    FDefaultCursor: LongWord;
    procedure DeleteCursor(Index: Integer);
  end;
function dep_004088AC(hCursor: LongWord): LongBool; stdcall;
implementation
function dep_004088AC(hCursor: LongWord): LongBool; stdcall; begin Result := False; end;
procedure TScreen.DeleteCursor(Index: Integer);
var
  P, Q: PCursorRec;
begin
  P := FCursorList;
  Q := nil;
  while (P <> nil) and (P^.Index <> Index) do
  begin
    Q := P;
    P := P^.Next;
  end;
  if P <> nil then
  begin
    dep_004088AC(P^.Handle);
    if Q = nil then FCursorList := P^.Next else Q^.Next := P^.Next;
    Dispose(P);
  end;
  if False then begin P := @P; Q := @Q; end;
end;
end.
