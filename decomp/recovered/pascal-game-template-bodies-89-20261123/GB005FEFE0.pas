unit GB005FEFE0;
//SYM sub_005FEFE0
interface
type
TC = class(TObject) Pad0: array[0..$115-5] of Byte; F115: Byte; end;
TB = class(TObject) Pad0: array[0..$68-5] of Byte; F68: TC; end;
TA = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: TB; end;
function dep_00705944: TA;
procedure dep_008471DC(B: Byte; A: Integer);
procedure sub_005FEFE0(A: Integer); stdcall;
implementation
function dep_00705944: TA; begin Result := nil; end;
procedure dep_008471DC(B: Byte; A: Integer); begin end;
procedure sub_005FEFE0(A: Integer); stdcall;
begin
  dep_008471DC(dep_00705944.F4C.F68.F115, A);
end;
end.
