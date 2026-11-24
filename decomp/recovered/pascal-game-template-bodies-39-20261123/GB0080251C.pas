unit GB0080251C;
interface
type
TW0080251C_0 = class;
TV0080251C = class;
TW0080251C_0 = class(TObject)
  Pad0: array[0..56299] of Byte;
  FDBF0: Integer;
end;
TV0080251C = class(TObject)
  procedure dep_008023A4(P0: TObject);
  procedure dep_00803094(P0: Integer);
  procedure dep_004F31F0(P0: TObject);
  procedure sub_0080251C(A: TW0080251C_0);
end;
TC00801968 = class(TW0080251C_0) end;
implementation
procedure TV0080251C.dep_008023A4(P0: TObject);
begin end;
procedure TV0080251C.dep_00803094(P0: Integer);
begin end;
procedure TV0080251C.dep_004F31F0(P0: TObject);
begin end;
procedure TV0080251C.sub_0080251C(A: TW0080251C_0);
begin
  if (A is TC00801968) then begin
dep_008023A4(A);
dep_00803094(A.FDBF0);
end;
  dep_004F31F0(A);
end;
end.
