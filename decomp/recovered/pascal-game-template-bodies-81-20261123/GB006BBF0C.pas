unit GB006BBF0C;
interface
type
TC = class(TObject) public
  FPad: array[0..$BB] of Byte; FC0: TObject;
end;
TM = class(TObject) public
  FPad: array[0..$47] of Byte; F4C: TObject;
end;
TV = class(TObject)
  procedure dep_004CB720(P: TObject);
end;
function dep_00705944: TM;
function dep_007101F0(O: TObject): TC;
function dep_00710280(O: TObject): TObject;
procedure sub_006BBF0C(B: Boolean); stdcall;
implementation
procedure TV.dep_004CB720(P: TObject); begin end;
function dep_00705944: TM; begin Result := nil; end;
function dep_007101F0(O: TObject): TC; begin Result := nil; end;
function dep_00710280(O: TObject): TObject; begin Result := nil; end;
procedure sub_006BBF0C(B: Boolean); stdcall;
begin
  if B then
    TV(dep_007101F0(dep_00705944.F4C).FC0).dep_004CB720(dep_007101F0(dep_00705944.F4C))
  else
    TV(dep_007101F0(dep_00705944.F4C).FC0).dep_004CB720(dep_00710280(dep_00705944.F4C));
end;
end.
