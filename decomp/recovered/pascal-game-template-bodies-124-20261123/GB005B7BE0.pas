unit GB005B7BE0;
interface
type
TBA = array[0..$7FFFFFFE] of Byte;
PBA = ^TBA;
TMsg = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  function dep_005B3DE8: Integer;
  function dep_005B3E14: Integer;
  function dep_005B3DF8: Integer;
  procedure dep_005B3FA4(var I: Integer);
  function dep_005B415C: Integer;
  function dep_005B3E40: PBA;
  function dep_005B3E30: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$1C-$14-1] of Byte;
  F1C: Integer;
  procedure V0(M: TMsg); virtual;
end;
TL = class(TObject)
  function dep_0089DF38(O: TQ): Integer;
  procedure dep_0089DD90(O: TQ);
  procedure dep_0089E038(O: TQ);
end;
TS = class(TObject)
  procedure dep_00427EC8(const Buf; C: Integer);
  procedure dep_00427C84(const P: Int64);
end;
T74 = class(TObject)
  procedure dep_008983A4(S: TS);
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  F1C: Integer;
  F20: TQ;
  F24: TQ;
  Pad1: array[0..$74-$28-1] of Byte;
  F74: T74;
  F78: Integer;
  Pad2: array[0..$98-$7C-1] of Byte;
  F98: Integer;
  F9C: Integer;
  procedure V0(O: TQ); virtual;
  procedure V1(O: TQ); virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(O: TQ); virtual;
  procedure V5(O: TQ; M: TMsg); virtual;
  procedure V6; virtual;
  procedure V7(O: TQ); virtual;
  procedure V8(B: Byte); virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  function V11: TQ; virtual;
  procedure dep_005B58A4(I: Integer);
  function dep_005BAB04(I: Integer): TQ;
  procedure sub_005B7BE0(P1: TMsg; P2: TQ);
end;
procedure dep_008CE250(B: Boolean; P: Pointer);
var dep_00422CFC: TClass;
implementation
function TMsg.dep_005B3DE8: Integer; begin Result := 0; end;
function TMsg.dep_005B3E14: Integer; begin Result := 0; end;
function TMsg.dep_005B3DF8: Integer; begin Result := 0; end;
procedure TMsg.dep_005B3FA4(var I: Integer); begin end;
function TMsg.dep_005B415C: Integer; begin Result := 0; end;
function TMsg.dep_005B3E40: PBA; begin Result := nil; end;
function TMsg.dep_005B3E30: Integer; begin Result := 0; end;
procedure TQ.V0(M: TMsg); begin end;
function TL.dep_0089DF38(O: TQ): Integer; begin Result := 0; end;
procedure TL.dep_0089DD90(O: TQ); begin end;
procedure TL.dep_0089E038(O: TQ); begin end;
procedure TS.dep_00427EC8(const Buf; C: Integer); begin end;
procedure TS.dep_00427C84(const P: Int64); begin end;
procedure T74.dep_008983A4(S: TS); begin end;
procedure TX.V0(O: TQ); begin end;
procedure TX.V1(O: TQ); begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4(O: TQ); begin end;
procedure TX.V5(O: TQ; M: TMsg); begin end;
procedure TX.V6; begin end;
procedure TX.V7(O: TQ); begin end;
procedure TX.V8(B: Byte); begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
function TX.V11: TQ; begin Result := nil; end;
procedure TX.dep_005B58A4(I: Integer); begin end;
function TX.dep_005BAB04(I: Integer): TQ; begin Result := nil; end;
procedure dep_008CE250(B: Boolean; P: Pointer); begin end;
procedure TX.sub_005B7BE0(P1: TMsg; P2: TQ);
var I, L: Integer; S: TS;
begin
  try
    if P1.dep_005B3DE8 > 1000 then begin
      if P2 <> nil then V5(P2, P1);
      Exit;
    end;
    if P1.dep_005B3DE8 = 100 then begin
      if P2 <> nil then P2.V0(P1);
      V4(P2);
      Exit;
    end;
    if P1.dep_005B3DE8 = 201 then begin
      if P1.dep_005B3E14 <> F20.F10 then Exit;
      P1.dep_005B3FA4(L);
      F24.F1C := L;
      F24.V0(P1);
      if F18.dep_0089DF38(F20) < 0 then begin
        F18.dep_0089DD90(F20);
        V0(F20);
      end;
      P1.dep_005B3FA4(L);
      for I := L - 1 downto 0 do begin
        P1.dep_005B3FA4(L);
        dep_008CE250(F20.F10 <> L, nil);
        P2 := dep_005BAB04(L);
        if P2 = nil then begin
          P2 := V11;
          P2.F10 := L;
          F18.dep_0089DD90(P2);
          P2.V0(P1);
          V0(P2);
        end else
          P2.V0(P1);
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 202 then begin
      dep_005B58A4(1);
      Exit;
    end;
    if P1.dep_005B3DE8 = 203 then begin
      dep_005B58A4(0);
      Exit;
    end;
    if P1.dep_005B3DE8 = 102 then begin
      if P1.dep_005B3DF8 = F20.F10 then Exit;
      if P2 = nil then begin
        P2 := V11;
        P2.F10 := P1.dep_005B3DF8;
        F18.dep_0089DD90(P2);
        P2.V0(P1);
        V0(P2);
      end else
        P2.V0(P1);
      Exit;
    end;
    if P1.dep_005B3DE8 = 103 then begin
      if P1.dep_005B3DF8 = F20.F10 then Exit;
      if P2 <> nil then begin
        F18.dep_0089E038(P2);
        V1(P2);
        P2.Free;
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 200 then begin
      F24.V0(P1);
      V8(8);
      Exit;
    end;
    if P1.dep_005B3DE8 = 50 then begin
      F98 := P1.dep_005B3DF8;
      F9C := P1.dep_005B3E14;
      S := TS(dep_00422CFC.Create);
      try
        F78 := P1.dep_005B415C;
        S.dep_00427EC8(P1.dep_005B3E40^[P1.F10], P1.dep_005B3E30);
        S.dep_00427C84(0);
        F74.dep_008983A4(S);
        V7(P2);
      finally
        S.Free;
      end;
      Exit;
    end;
  except
  end;
end;
end.
