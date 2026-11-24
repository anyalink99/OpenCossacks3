unit GB004EC738;
interface
type TMP004EC738_80 = procedure of object;
type
TW004EC738_0 = class;
TW004EC738_1 = class;
TV004EC738 = class;
TW004EC738_0 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW004EC738_1;
end;
TW004EC738_1 = class(TObject)
  procedure dep_0088FACC(P0: Integer);
end;
TV004EC738 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Boolean;
  Pad1: array[0..74] of Byte;
  F80: TMP004EC738_80;
  procedure sub_004EC738(A: TW004EC738_0; B: Integer);
end;
procedure dep_004AFB6C(P0: Integer); stdcall;
implementation
procedure TW004EC738_1.dep_0088FACC(P0: Integer);
begin end;
procedure dep_004AFB6C(P0: Integer); stdcall;
begin end;
procedure TV004EC738.sub_004EC738(A: TW004EC738_0; B: Integer);
begin
  if B = 0 then begin
A.F64.dep_0088FACC(0);
end;
  if Assigned(F80) then begin
F80;
Exit;
end;
  if not F34 then Exit;
  dep_004AFB6C(3168);
  dep_004AFB6C(3169);
  dep_004AFB6C(3170);
  dep_004AFB6C(3171);
end;
end.
