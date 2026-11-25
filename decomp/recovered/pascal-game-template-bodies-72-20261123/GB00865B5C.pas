unit GB00865B5C;
interface
type
TReplaceFlags = set of (rfReplaceAll, rfIgnoreCase);
TRec = record
  Name: AnsiString;
  Value: AnsiString;
  X: Integer;
end;
TL = class(TObject)
  procedure dep_0089A38C(const S: AnsiString);
end;
TV00865B5C = class(TObject)
  F4: array of TRec;
  function dep_00865328: Integer;
  procedure sub_00865B5C(L: TL; B: Boolean);
end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TReplaceFlags): AnsiString;
implementation
procedure TL.dep_0089A38C(const S: AnsiString); begin end;
function TV00865B5C.dep_00865328: Integer; begin Result := 0; end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TReplaceFlags): AnsiString; begin Result := ''; end;
procedure TV00865B5C.sub_00865B5C(L: TL; B: Boolean);
var I: Integer; N, V, S: AnsiString;
begin
  for I := 0 to dep_00865328 - 1 do begin
    V := F4[I].Value;
    V := dep_00412404(V, #13#10, '@', [rfReplaceAll]);
    if B then
      V := dep_00412404(V, '"', '""', [rfReplaceAll]);
    N := F4[I].Name;
    if B then
      S := N + ';"' + V + '"'
    else
      S := N + ';' + V;
    L.dep_0089A38C(S);
  end;
end;
end.
