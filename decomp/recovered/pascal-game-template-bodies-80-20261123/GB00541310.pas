unit GB00541310;
interface
type
TV2 = record X, Y: Single; end;
TA = record A, B, C: Integer; end;
TR = class(TObject)
  procedure dep_004AFDCC;
end;
TX = class(TObject)
  function dep_0053F6D4: Boolean;
  function dep_005403C0(const S: WideString): TR;
  procedure dep_00540124(const A: TA; B: Boolean; C: Integer);
  procedure dep_00541270(const A: TA; const S: AnsiString; const R: TV2);
  procedure sub_00541310(const A: TA; const S: WideString; const R: TV2);
end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDBC;
implementation
procedure TR.dep_004AFDCC; begin end;
function TX.dep_0053F6D4: Boolean; begin Result := False; end;
function TX.dep_005403C0(const S: WideString): TR; begin Result := nil; end;
procedure TX.dep_00540124(const A: TA; B: Boolean; C: Integer); begin end;
procedure TX.dep_00541270(const A: TA; const S: AnsiString; const R: TV2); begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDBC; begin end;
procedure TX.sub_00541310(const A: TA; const S: WideString; const R: TV2);
begin
  if dep_0053F6D4 then begin
    dep_005403C0(S).dep_004AFDCC;
    dep_004AFE74(R.X, R.Y, 0);
    dep_00540124(A, True, 0);
    dep_004AFDBC;
  end else
    dep_00541270(A, S, R);
end;
end.
