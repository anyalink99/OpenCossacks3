unit GB008E89B4;
interface
type
TV008E89B4 = class;
TV008E89B4 = class(TObject)
  procedure dep_008E89E4(P0: Integer; P1: Integer; P2: Integer);
  procedure dep_008E8E10(P0: Integer; P1: Integer);
  procedure dep_008E8C04(P0: Integer; P1: Integer);
  procedure sub_008E89B4(A: Integer; B: Integer);
end;
implementation
procedure TV008E89B4.dep_008E89E4(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV008E89B4.dep_008E8E10(P0: Integer; P1: Integer);
begin end;
procedure TV008E89B4.dep_008E8C04(P0: Integer; P1: Integer);
begin end;
procedure TV008E89B4.sub_008E89B4(A: Integer; B: Integer);
begin
  dep_008E89E4(A, B, 0);
  dep_008E8E10(A, B);
  dep_008E8C04(A, B);
end;
end.
