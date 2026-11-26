unit GB00686930;
interface
type
TQ = class(TObject)
  procedure dep_005B6AF0(A, B: Integer);
end;
TR = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TQ;
end;
TS = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TR;
end;
function dep_00705944(S: AnsiString): TS; stdcall;
procedure sub_00686930(A1, A2: Integer; S: AnsiString); stdcall;
implementation
procedure TQ.dep_005B6AF0(A, B: Integer); begin end;
function dep_00705944(S: AnsiString): TS; stdcall; begin Result := nil; end;
procedure sub_00686930(A1, A2: Integer; S: AnsiString); stdcall;
begin
  dep_00705944(S).F4C.F6C.dep_005B6AF0(A1, A2);
end;
end.
