unit GB005B784C;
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
  procedure dep_005B3FC8(var S: string);
  function dep_005B415C: Integer;
  function dep_005B3E40: PBA;
  function dep_005B3E30: Integer;
  procedure dep_005B4544(I: Integer);
  procedure dep_005B4774(I: Integer);
  procedure dep_005B3D2C;
end;
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: string;
  F1C: Integer;
  procedure V0(M: TMsg); virtual;
  procedure V1(M: TMsg); virtual;
end;
TL = class(TObject)
  procedure dep_0089DD90(O: TQ);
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
  procedure dep_005BA194(M: TMsg; A, B: TQ; C: Integer);
  function dep_005BAB04(I: Integer): TQ;
  function dep_005BAB34: Integer;
  function dep_005BAAE0(I: Integer): TQ;
  procedure sub_005B784C(P1: TMsg; P2: TQ);
end;
function dep_005B3D08: TMsg;
var dep_00422CFC: TClass;
implementation
function TMsg.dep_005B3DE8: Integer; begin Result := 0; end;
function TMsg.dep_005B3E14: Integer; begin Result := 0; end;
function TMsg.dep_005B3DF8: Integer; begin Result := 0; end;
procedure TMsg.dep_005B3FC8(var S: string); begin end;
function TMsg.dep_005B415C: Integer; begin Result := 0; end;
function TMsg.dep_005B3E40: PBA; begin Result := nil; end;
function TMsg.dep_005B3E30: Integer; begin Result := 0; end;
procedure TMsg.dep_005B4544(I: Integer); begin end;
procedure TMsg.dep_005B4774(I: Integer); begin end;
procedure TMsg.dep_005B3D2C; begin end;
procedure TQ.V0(M: TMsg); begin end;
procedure TQ.V1(M: TMsg); begin end;
procedure TL.dep_0089DD90(O: TQ); begin end;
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
procedure TX.dep_005BA194(M: TMsg; A, B: TQ; C: Integer); begin end;
function TX.dep_005BAB04(I: Integer): TQ; begin Result := nil; end;
function TX.dep_005BAB34: Integer; begin Result := 0; end;
function TX.dep_005BAAE0(I: Integer): TQ; begin Result := nil; end;
function dep_005B3D08: TMsg; begin Result := nil; end;
procedure TX.sub_005B784C(P1: TMsg; P2: TQ);
var S: string; V: Integer; M: TMsg; Strm: TS; I: Integer;
begin
  try
    M := nil;
    if P1.dep_005B3DE8 > 1000 then begin
      if P2 = nil then Exit;
      if (P1.dep_005B3E14 <> 0) and (P1.dep_005B3E14 <> F20.F10) then
        dep_005BA194(P1, P2, nil, 0);
      V5(P2, P1);
      Exit;
    end;
    if P1.dep_005B3DE8 = 100 then begin
      if P2 = nil then Exit;
      P2.V0(P1);
      V4(P2);
      Exit;
    end;
    if P1.dep_005B3DE8 = 101 then begin
      P1.dep_005B3FC8(S);
      if (P2 <> nil) or (S = F24.F18) then begin
        if P2 = nil then begin
          V := P1.dep_005B3DF8;
          P2 := V11;
          P2.F10 := V;
          F18.dep_0089DD90(P2);
          P2.V0(P1);
          V0(P2);
          if dep_005BAB04(V) = nil then P2 := nil;
        end else
          P2.V0(P1);
        if P2 <> nil then begin
          try
            M := dep_005B3D08;
            M.dep_005B4544(201);
            M.dep_005B4774(F24.F1C);
            F24.V1(M);
            M.dep_005B4774(dep_005BAB34 - 1);
            for I := 0 to dep_005BAB34 - 1 do
              if P2 <> dep_005BAAE0(I) then begin
                M.dep_005B4774(dep_005BAAE0(I).F10);
                dep_005BAAE0(I).V1(M);
              end;
            dep_005BA194(M, nil, P2, 0);
            M.dep_005B4544(102);
            P2.V1(M);
            dep_005BA194(M, P2, nil, 0);
          finally
            M.dep_005B3D2C;
          end;
        end;
      end else begin
        try
          M := dep_005B3D08;
          M.dep_005B4544(202);
          dep_005BA194(M, nil, P2, 0);
        finally
          M.dep_005B3D2C;
        end;
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 50 then begin
      F98 := P1.dep_005B3DF8;
      F9C := P1.dep_005B3E14;
      Strm := TS(dep_00422CFC.Create);
      try
        F78 := P1.dep_005B415C;
        Strm.dep_00427EC8(P1.dep_005B3E40^[P1.F10], P1.dep_005B3E30);
        Strm.dep_00427C84(0);
        F74.dep_008983A4(Strm);
        V7(P2);
      finally
        Strm.Free;
      end;
      Exit;
    end;
  except
  end;
end;
end.
