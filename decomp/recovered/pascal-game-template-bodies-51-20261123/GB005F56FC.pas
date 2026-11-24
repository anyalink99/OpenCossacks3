unit GB005F56FC;
interface
type TMP005F56FC_288 = procedure(P0: TObject) of object;
type
TV005F56FC = class;
TV005F56FC = class(TObject)
  Pad0: array[0..635] of Byte;
  F280: Integer;
  Pad1: array[0..3] of Byte;
  F288: TMP005F56FC_288;
  procedure sub_005F56FC(A: Integer);
end;
implementation
procedure TV005F56FC.sub_005F56FC(A: Integer);
begin
  if A = F280 then Exit;
  F280 := A;
  if not Assigned(F288) then Exit;
  F288(Self);
end;
end.
