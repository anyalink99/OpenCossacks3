unit GB0076FC88;
interface
type
TA = class(TObject)
  procedure dep_0057EF34(P: Pointer);
end;
T268 = class(TObject)
  function dep_0057E75C(A: TA; const S: AnsiString): Pointer;
end;
T5C = class(TObject)
  procedure dep_004CFEDC;
  procedure dep_004CFEE0;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  Pad1: array[0..$268-$60-1] of Byte;
  F268: T268;
  function sub_0076FC88(A: TA; S: AnsiString): Pointer;
end;
implementation
procedure TA.dep_0057EF34(P: Pointer); begin end;
function T268.dep_0057E75C(A: TA; const S: AnsiString): Pointer; begin Result := nil; end;
procedure T5C.dep_004CFEDC; begin end;
procedure T5C.dep_004CFEE0; begin end;
function TX.sub_0076FC88(A: TA; S: AnsiString): Pointer;
begin
  if (F268 <> nil) and (A <> nil) then begin
    F5C.dep_004CFEDC;
    Result := F268.dep_0057E75C(A, S);
    A.dep_0057EF34(Result);
    F5C.dep_004CFEE0;
  end else
    Result := nil;
end;
end.
