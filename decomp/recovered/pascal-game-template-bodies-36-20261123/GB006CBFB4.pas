unit GB006CBFB4;
interface
type
TV006CBFB4 = class;
TW006CBFB4_1 = class;
TV006CBFB4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..0] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: Byte;
  F15: Byte;
  procedure dep_004CC950(P0: TObject);
  procedure sub_006CBFB4(A: TW006CBFB4_1);
end;
TW006CBFB4_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042BA14(P0: Byte);
end;
implementation
procedure TV006CBFB4.dep_004CC950(P0: TObject);
begin end;
procedure TW006CBFB4_1.dep_0042C238(P0: Integer);
begin end;
procedure TW006CBFB4_1.dep_0042BA14(P0: Byte);
begin end;
procedure TV006CBFB4.sub_006CBFB4(A: TW006CBFB4_1);
begin
  dep_004CC950(A);
  A.dep_0042C238(0);
  A.dep_0042BA14(F10);
  A.dep_0042BA14(F12);
  A.dep_0042BA14(F14);
  A.dep_0042BA14(F15);
end;
end.
