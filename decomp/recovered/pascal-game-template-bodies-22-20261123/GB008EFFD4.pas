unit GB008EFFD4;
interface
type
TV008EFFD4 = class;
TW008EFFD4_1 = class;
TV008EFFD4 = class(TObject)
  procedure dep_004770E4(P0: TObject);
  procedure sub_008EFFD4(A: TW008EFFD4_1);
end;
TW008EFFD4_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
procedure TV008EFFD4.dep_004770E4(P0: TObject);
begin end;
procedure TV008EFFD4.sub_008EFFD4(A: TW008EFFD4_1);
begin
  dep_004770E4(A);
  A.F8 := ((A.F8 and -129) or 262144);
end;
end.
