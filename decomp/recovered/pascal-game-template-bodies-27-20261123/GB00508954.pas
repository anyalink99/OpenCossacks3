unit GB00508954;
interface
type
TV00508954 = class;
TW00508954_1 = class;
TV00508954 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00508954_1;
  procedure dep_00506798(P0: Integer);
  procedure sub_00508954(A: Integer; B: Integer; S0: Single; S1: Single);
end;
TW00508954_1 = class(TObject)
  procedure dep_004A9D04(P0: Single; P1: Single; P2: Single);
end;
implementation
procedure TV00508954.dep_00506798(P0: Integer);
begin end;
procedure TW00508954_1.dep_004A9D04(P0: Single; P1: Single; P2: Single);
begin end;
procedure TV00508954.sub_00508954(A: Integer; B: Integer; S0: Single; S1: Single);
begin
  F24.dep_004A9D04(S0, S1, 0.0);
  dep_00506798(A);
end;
end.
