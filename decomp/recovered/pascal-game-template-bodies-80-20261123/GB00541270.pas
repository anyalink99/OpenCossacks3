unit GB00541270;
interface
type
TPt = record X, Y: Single; end;
TR8 = record A, B: Integer; end;
TX = class(TObject)
  function dep_0053F6D4: Boolean;
  procedure dep_00541310(const P: TR8; const W: WideString; const R: TPt);
  procedure dep_00540354(const S: AnsiString);
  procedure dep_00540124(const P: TR8; B: Boolean; Z: Integer);
  procedure sub_00541270(const P: TR8; const S: AnsiString; const R: TPt);
end;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
function TX.dep_0053F6D4: Boolean; begin Result := False; end;
procedure TX.dep_00541310(const P: TR8; const W: WideString; const R: TPt); begin end;
procedure TX.dep_00540354(const S: AnsiString); begin end;
procedure TX.dep_00540124(const P: TR8; B: Boolean; Z: Integer); begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TX.sub_00541270(const P: TR8; const S: AnsiString; const R: TPt);
begin
  if dep_0053F6D4 then
    dep_00541310(P, S, R)
  else
  begin
    dep_00540354(S);
    dep_004AFDCC;
    dep_004AFE74(R.X, R.Y, 0);
    dep_00540124(P, True, 0);
    dep_004AFDBC;
  end;
end;
end.
