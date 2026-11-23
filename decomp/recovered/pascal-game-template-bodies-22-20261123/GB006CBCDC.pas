unit GB006CBCDC;
interface
type
TV006CBCDC = class;
TV006CBCDC = class(TObject)
  procedure dep_004CCB54(P0: Integer; P1: Integer);
  procedure dep_006CBB9C(P0: Integer);
  procedure sub_006CBCDC(A: Integer; B: Integer);
end;
implementation
procedure TV006CBCDC.dep_004CCB54(P0: Integer; P1: Integer);
begin end;
procedure TV006CBCDC.dep_006CBB9C(P0: Integer);
begin end;
procedure TV006CBCDC.sub_006CBCDC(A: Integer; B: Integer);
begin
  dep_004CCB54(A, B);
  dep_006CBB9C(B);
end;
end.
