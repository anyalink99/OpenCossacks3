unit GB005FF368;
interface
type
TB = class(TObject) end;
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
function dep_00705944(A: Single): TA; stdcall;
function dep_00710280(B: TB): Pointer;
procedure dep_007A5C08(P: Pointer);
procedure dep_007A5C30(P: Pointer);
procedure sub_005FF368(A, B: Single); stdcall;
implementation
function dep_00705944(A: Single): TA; stdcall; begin Result := nil; end;
function dep_00710280(B: TB): Pointer; begin Result := nil; end;
procedure dep_007A5C08(P: Pointer); begin end;
procedure dep_007A5C30(P: Pointer); begin end;
procedure sub_005FF368(A, B: Single); stdcall;
begin
  dep_007A5C08(dep_00710280(dep_00705944(A).F4C));
  dep_007A5C30(dep_00710280(dep_00705944(B).F4C));
end;
end.
