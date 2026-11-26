unit GB00826DF0;
interface
type
PG = ^TG;
TG = record
  Pad0: array[0..$108-1] of Byte;
  F108: Byte;
  Pad1: array[0..$114-$109-1] of Byte;
  F114: Byte;
end;
PA = ^TA;
TA = record
  Pad0: array[0..$64-1] of Byte;
  F64: PG;
end;
TE = class(TObject)
  procedure dep_004EEC6C(const P: TA);
  procedure dep_004EECC8(const P: TA);
end;
TC = class(TObject)
  Pad0: array[0..$80-5] of Byte;
  F80: TE;
  procedure dep_004F00DC(const P: TA);
  procedure dep_004F025C(const P: TA);
end;
TI2 = class(TObject)
  procedure dep_004CBD38(const P: TA);
end;
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TI2;
end;
PArr = ^TArr;
TArr = array[0..1000] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TB = class(TObject)
  F4: TL;
  F8: Integer;
  FC: TC;
end;
TZ = class(TObject)
  procedure sub_00826DF0(P1: PA; P2: TObject);
end;
implementation
procedure dep_0088FAF8(const G: TG; B: Byte); begin end;
procedure TE.dep_004EEC6C(const P: TA); begin end;
procedure TE.dep_004EECC8(const P: TA); begin end;
procedure TC.dep_004F00DC(const P: TA); begin end;
procedure TC.dep_004F025C(const P: TA); begin end;
procedure TI2.dep_004CBD38(const P: TA); begin end;
procedure dep_004AFC3C(T, N: Cardinal; V: Single); stdcall; begin end;
procedure TZ.sub_00826DF0(P1: PA; P2: TObject);
var S: Byte; I: Integer;
begin
  S := P1.F64.F114;
  dep_0088FAF8(P1.F64^, 0);
  TB(P2).FC.dep_004F00DC(P1^);
  if (P1.F64.F108 and 4) <> 0 then TB(P2).FC.F80.dep_004EEC6C(P1^);
  dep_004AFC3C($DE1, $2802, 10496);
  dep_004AFC3C($DE1, $2803, 10496);
  for I := TB(P2).F4.FC - 1 downto 0 do TB(P2).F4.F8^[I].FC.dep_004CBD38(P1^);
  if (P1.F64.F108 and 4) <> 0 then TB(P2).FC.F80.dep_004EECC8(P1^);
  TB(P2).FC.dep_004F025C(P1^);
  dep_0088FAF8(P1.F64^, S);
end;
end.
