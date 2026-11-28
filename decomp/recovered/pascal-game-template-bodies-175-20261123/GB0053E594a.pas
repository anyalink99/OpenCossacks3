unit GB0053E594a;
interface
uses Classes;
type
PRec = ^TRec;
TRec = record S: WideString; end;
TX = class(TObject)
  F4: TList;
  procedure dep_0053E4F0(const S: WideString);
  procedure sub_0053E594(I: Integer; const S: WideString);
end;
implementation
procedure TX.dep_0053E4F0(const S: WideString); begin end;
procedure TX.sub_0053E594(I: Integer; const S: WideString);
var P: PRec;
begin
  if (I >= 0) and (I < F4.Count) then
  begin
    P := F4[I];
    if P <> nil then
      P^.S := S;
  end
  else
    dep_0053E4F0(S);
end;
end.
