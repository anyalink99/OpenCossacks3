unit GB0076441C;
interface
type
TR = record X, Y: Integer; end;
TQ = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TR;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TA = class(TObject)
  F4: Integer;
  Pad0: array[0..$40-$8-1] of Byte;
  F40: TL;
  F44: TL;
  Pad1: array[0..$50-$48-1] of Byte;
  F50: TR;
  procedure dep_00762C10;
end;
TP = class(TObject)
  procedure M(P: TQ); virtual;
end;
TX = class(TP)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$A0-$65-1] of Byte;
  FA0: TR;
  Pad2: array[0..$C4-$A8-1] of Byte;
  FC4: Boolean;
  Pad3: array[0..$C8-$C5-1] of Byte;
  FC8: TA;
  procedure dep_007644CC;
  procedure M(P: TQ); override;
end;
implementation
procedure TP.M(P: TQ); begin end;
procedure TA.dep_00762C10; begin end;
procedure TX.dep_007644CC; begin end;
procedure TX.M(P: TQ);
begin
  if F64 and (FC8.F4 > 0) and (FC8.F40.FC + FC8.F44.FC > 0) then begin
    FA0 := P.F8;
    FC8.F50 := P.F8;
    if not FC4 then
      dep_007644CC;
    FC8.dep_00762C10;
  end;
  inherited M(P);
end;
end.
