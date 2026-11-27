unit GB004076A8;
interface
type
TP = class(TObject)
  F4: Pointer;
end;
procedure dep_00403064(E: Byte);
procedure sub_004076A8(P: TP);
implementation
procedure dep_00403064(E: Byte); begin end;
procedure sub_004076A8(P: TP);
begin
  if P.F4 <> nil then dep_00403064(2);
end;
end.
