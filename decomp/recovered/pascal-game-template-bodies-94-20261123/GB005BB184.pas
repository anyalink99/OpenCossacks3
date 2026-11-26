unit GB005BB184;
interface
type
TQ = record F: Integer; end;
PQ = ^TQ;
TL = class(TObject)
  F4: Integer;
  F8: PQ;
  procedure dep_0089DE54(P: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TL;
  F44: Integer;
  procedure sub_005BB184;
end;
implementation
procedure TL.dep_0089DE54(P: Integer); begin end;
procedure TX.sub_005BB184;
begin
  F44 := F40.F8^.F;
  F40.dep_0089DE54(0);
end;
end.
