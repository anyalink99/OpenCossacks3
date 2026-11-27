unit GB0085787C;
interface
type
T64 = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: Byte;
  Pad1: array[0..$128-$8D-1] of Byte;
  F128: Byte;
  Pad2: array[0..$12C-$129-1] of Byte;
  F12C: Integer;
  Pad3: array[0..$131-$130-1] of Byte;
  F131: Byte;
  Pad4: Byte;
  F133: Byte;
  procedure dep_0088F148(B: Byte);
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FB34(A: Byte; S: Single);
end;
TP = record
  Pad0: array[0..$64-1] of Byte;
  F64: T64;
  Pad1: array[0..$103-$68-1] of Byte;
  F103: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104: Byte;
  Pad1: array[0..$1AC-$105-1] of Byte;
  F1AC: Boolean;
  F1AD: Boolean;
  Pad2: array[0..$1B0-$1AE-1] of Byte;
  F1B0: Byte;
  F1B1: Byte;
  F1B2: Byte;
  Pad3: Byte;
  F1B4: Integer;
  procedure sub_0085787C(var P: TP);
end;
procedure dep_008CE250(A, B: Integer);
implementation
procedure T64.dep_0088F148(B: Byte); begin end;
procedure T64.dep_0088F0F0(B: Byte); begin end;
procedure T64.dep_0088FB78(A, B: Byte); begin end;
procedure T64.dep_0088FB34(A: Byte; S: Single); begin end;
procedure dep_008CE250(A, B: Integer); begin end;
procedure TX.sub_0085787C(var P: TP);
begin
  if not P.F103 then
  begin
    F1AC := (P.F64.F8C and 4) <> 0;
    F1AD := (P.F64.F8C and 1) <> 0;
    F1B0 := P.F64.F131;
    F1B1 := P.F64.F133;
    F1B2 := P.F64.F128;
    F1B4 := P.F64.F12C;
    case F104 of
      0:
        begin
          P.F64.dep_0088F148(2);
          P.F64.dep_0088F148(0);
        end;
      1:
        begin
          P.F64.dep_0088F0F0(2);
          P.F64.dep_0088FB78(6, 7);
        end;
      2:
        begin
          P.F64.dep_0088F0F0(2);
          P.F64.dep_0088FB78(6, 1);
        end;
      3:
        begin
          P.F64.dep_0088F148(2);
          P.F64.dep_0088F148(0);
          P.F64.dep_0088F0F0(0);
          P.F64.dep_0088FB34(7, 0.5);
        end;
      4:
        begin
          P.F64.dep_0088F148(2);
          P.F64.dep_0088F148(0);
          P.F64.dep_0088F0F0(0);
          P.F64.dep_0088FB34(7, 1);
        end;
      5:
        begin
          P.F64.dep_0088F0F0(2);
          P.F64.dep_0088FB78(4, 0);
        end;
    else
      dep_008CE250(0, 0);
    end;
  end;
end;
end.
