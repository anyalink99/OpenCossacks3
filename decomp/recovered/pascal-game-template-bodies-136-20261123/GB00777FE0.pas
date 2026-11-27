unit GB00777FE0;
//SYM TX.sub_00777FE0
interface
type
TG = record Pad: array[0..15] of Byte; end;
PG = ^TG;
TS = set of 0..7;
TP = class(TObject) Pad0: array[0..$64-5] of Byte; F64: PG; end;
TR = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  Pad1: array[0..$64-$3D-1] of Byte;
  F64: Boolean;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure V36; virtual; abstract;
  procedure V37; virtual; abstract;
  procedure V38(P: TObject; B: Boolean; X: Integer); virtual; abstract;
end;
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$D8-$65-1] of Byte;
  FD8: Boolean;
  procedure dep_004CBD38(P: TP);
end;
TOb = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC;
  Pad1: array[0..$138-$CC-1] of Byte;
  F138: TR;
end;
TX = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: TOb;
  procedure sub_00777FE0(P1: Integer; P2: TP);
end;
procedure dep_0088F148(const G: TG; A: Byte);
procedure dep_0088F0F0(const G: TG; A: Byte);
implementation
procedure TC.dep_004CBD38(P: TP); begin end;
procedure dep_0088F148(const G: TG; A: Byte); begin end;
procedure dep_0088F0F0(const G: TG; A: Byte); begin end;
procedure TX.sub_00777FE0(P1: Integer; P2: TP);
begin
  if F100 <> nil then with F100 do begin
    if F138.F64 then begin
      if 2 in F138.F3C then
        dep_0088F148(P2.F64^, 5);
      F138.V38(TObject(Integer(P2) * 1), True, 0);
      if 2 in F138.F3C then
        dep_0088F0F0(P2.F64^, 5);
    end;
    if FC8.F64 and not FC8.FD8 then
      FC8.dep_004CBD38(P2);
  end;
end;
end.

