unit GB0055F4B0;
interface
type
TV0055F4B0 = class;
TW0055F4B0_1 = class;
TV0055F4B0 = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: Integer;
  F84: Integer;
  procedure dep_0055E0B8(P0: Integer; P1: TObject);
  procedure dep_0055F4E4(P0: Integer);
  procedure sub_0055F4B0(A: Integer; B: TW0055F4B0_1);
end;
TW0055F4B0_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
implementation
procedure TV0055F4B0.dep_0055E0B8(P0: Integer; P1: TObject);
begin end;
procedure TV0055F4B0.dep_0055F4E4(P0: Integer);
begin end;
procedure TV0055F4B0.sub_0055F4B0(A: Integer; B: TW0055F4B0_1);
begin
  dep_0055E0B8(A, B);
  F80 := B.F8;
  F84 := B.FC;
  dep_0055F4E4(A);
end;
end.
