unit GB006D8070;
interface
type
TV006D8070 = class;
TW006D8070_1 = class;
TV006D8070 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: Byte;
  procedure dep_004CC950(P0: TObject);
  procedure sub_006D8070(A: TW006D8070_1);
end;
TW006D8070_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042BA14(P0: Byte);
end;
implementation
procedure TV006D8070.dep_004CC950(P0: TObject);
begin end;
procedure TW006D8070_1.dep_0042C238(P0: Integer);
begin end;
procedure TW006D8070_1.dep_0042BA14(P0: Byte);
begin end;
procedure TV006D8070.sub_006D8070(A: TW006D8070_1);
begin
  dep_004CC950(A);
  A.dep_0042C238(0);
  A.dep_0042C238(F14);
  A.dep_0042BA14(F18);
end;
end.
