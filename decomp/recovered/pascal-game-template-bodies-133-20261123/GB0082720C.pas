unit GB0082720C;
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
  Pad0: array[0..$48-1] of Byte;
  F48: Pointer;
  Pad1: array[0..$64-$4C-1] of Byte;
  F64: PG;
  Pad2: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TE = class(TObject)
  procedure dep_004EEC6C(const P: TA);
  procedure dep_004EECC8(const P: TA);
end;
TQ = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Byte;
end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
  Pad1: array[0..$80-$1C-1] of Byte;
  F80: TE;
  procedure dep_004F00DC(const P: TA);
  procedure dep_004F025C(const P: TA);
end;
TI = class(TObject)
  procedure dep_007C4798(const P: TA);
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
  procedure sub_0082720C(P1: PA; P2: TObject);
end;
implementation
procedure dep_0088F148(const G: TG; B: Byte); begin end;
procedure TE.dep_004EEC6C(const P: TA); begin end;
procedure TE.dep_004EECC8(const P: TA); begin end;
procedure TC.dep_004F00DC(const P: TA); begin end;
procedure TC.dep_004F025C(const P: TA); begin end;
procedure TI.dep_007C4798(const P: TA); begin end;
var dep_008FA710: Integer;
procedure TZ.sub_0082720C(P1: PA; P2: TObject);
var B: Boolean; I: Integer;
begin
  P1.F48 := TB(P2).FC;
  if not P1.F102 then begin
    B := True;
    TB(P2).FC.dep_004F00DC(P1^);
    if (P1.F64.F108 and 4) <> 0 then TB(P2).FC.F80.dep_004EEC6C(P1^);
  end else if (TB(P2).FC.F18.F20 = 3) or (TB(P2).FC.F18.F20 = 4) then begin
    B := True;
    TB(P2).FC.dep_004F00DC(P1^);
  end else begin
    B := False;
    dep_0088F148(P1.F64^, 0);
  end;
  with TB(P2) do begin
    Inc(dep_008FA710, F4.FC);
    for I := F4.FC - 1 downto 0 do TB(P2).F4.F8^[I].dep_007C4798(P1^);
  end;
  if B then begin
    if (P1.F64.F108 and 4) <> 0 then TB(P2).FC.F80.dep_004EECC8(P1^);
    TB(P2).FC.dep_004F025C(P1^);
  end;
  P1.F48 := nil;
end;
end.
