unit GB0057EF34;
interface
type
TW0057EF34_0 = class;
TV0057EF34 = class;
TW0057EF34_0 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Integer;
  Pad1: array[0..99] of Byte;
  F118: Double;
  F120: Double;
  F128: Double;
  F130: Double;
  F138: Double;
  Pad2: array[0..47] of Byte;
  F170: Byte;
  Pad3: array[0..278] of Byte;
  F288: Double;
  F290: Double;
  Pad4: array[0..7] of Byte;
  F2A0: TV0057EF34;
end;
TV0057EF34 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Integer;
  procedure sub_0057EF34(A: TW0057EF34_0);
end;
const dep_0057EFC0: Byte = 0;
implementation
procedure TV0057EF34.sub_0057EF34(A: TW0057EF34_0);
begin
  if A = nil then Exit;
  A.F2A0 := Self;
  A.F170 := dep_0057EFC0;
  A.F288 := 0;
  A.F290 := 0;
  A.F118 := 0;
  A.F128 := 0;
  A.F120 := 0;
  A.F130 := 0;
  A.F138 := 0;
  A.FB0 := FB0;
end;
end.
