unit GB00736BEC;
interface
type
TMsg = class(TObject)
  function dep_005B3DE8: Integer;
  function dep_005B3E30: Integer;
  procedure dep_005B48D8(M: TMsg);
  procedure dep_005B4544(N: Integer);
  procedure dep_005B3D2C;
end;
TLk = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
end;
TA = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$1D-$14-1] of Byte;
  F1D: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..2] of Byte;
  FEC: TLk;
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  procedure v38; virtual;
  procedure v3C; virtual;
  procedure v40; virtual;
  procedure v44; virtual;
  procedure v48(A: TA); virtual;
  procedure v4C(M: TMsg); virtual;
  function dep_00736B08: TA;
  function dep_005BAB34: Integer;
  function dep_005BAAE0(I: Integer): TA;
  procedure dep_005BA5C8(M: TMsg; P: Pointer; B: Boolean);
  procedure dep_005BA6E4(A: TA; Msg: TMsg);
  procedure sub_00736BEC(A: TA; Msg: TMsg);
end;
function dep_005B3D08: TMsg;
implementation
function dep_005B3D08: TMsg; begin Result := nil; end;
function TMsg.dep_005B3DE8: Integer; begin Result := 0; end;
function TMsg.dep_005B3E30: Integer; begin Result := 0; end;
procedure TMsg.dep_005B48D8(M: TMsg); begin end;
procedure TMsg.dep_005B4544(N: Integer); begin end;
procedure TMsg.dep_005B3D2C; begin end;
procedure TLk.v0; begin end;
procedure TLk.v4; begin end;
procedure TX.v00; begin end;
procedure TX.v04; begin end;
procedure TX.v08; begin end;
procedure TX.v0C; begin end;
procedure TX.v10; begin end;
procedure TX.v14; begin end;
procedure TX.v18; begin end;
procedure TX.v1C; begin end;
procedure TX.v20; begin end;
procedure TX.v24; begin end;
procedure TX.v28; begin end;
procedure TX.v2C; begin end;
procedure TX.v30; begin end;
procedure TX.v34; begin end;
procedure TX.v38; begin end;
procedure TX.v3C; begin end;
procedure TX.v40; begin end;
procedure TX.v44; begin end;
procedure TX.v48(A: TA); begin end;
procedure TX.v4C(M: TMsg); begin end;
function TX.dep_00736B08: TA; begin Result := nil; end;
function TX.dep_005BAB34: Integer; begin Result := 0; end;
function TX.dep_005BAAE0(I: Integer): TA; begin Result := nil; end;
procedure TX.dep_005BA5C8(M: TMsg; P: Pointer; B: Boolean); begin end;
procedure TX.dep_005BA6E4(A: TA; Msg: TMsg); begin end;
procedure TX.sub_00736BEC(A: TA; Msg: TMsg);
var M: TMsg; Ok: Boolean; I: Integer;
begin
  M := nil;
  if Msg.dep_005B3DE8 = $4B0 then begin
    if (dep_00736B08.F10 <> A.F10) and (Msg.dep_005B3E30 > 0) then begin
      FEC.v0;
      try
        M := dep_005B3D08;
        M.dep_005B48D8(Msg);
        v4C(M);
      finally
        FEC.v4;
      end;
    end;
  end else if Msg.dep_005B3DE8 = $456 then begin
    if (FE8 = 1) and (A.F1D in [0..1]) then begin
      A.F1D := 1;
      if F1C in [2..3] then begin
        Ok := True;
        for I := 0 to dep_005BAB34 - 1 do
          if dep_005BAAE0(I).F1D <> 1 then begin
            Ok := False;
            Break;
          end;
        if Ok then begin
          try
            M := dep_005B3D08;
            M.dep_005B4544($457);
            dep_005BA5C8(M, nil, True);
          finally
            M.dep_005B3D2C;
          end;
        end;
      end;
    end;
  end else if Msg.dep_005B3DE8 = $457 then begin
    if FE8 = 1 then begin
      FE8 := 2;
      v44;
    end;
  end else if Msg.dep_005B3DE8 = $460 then begin
    if (FE8 = 2) and (A.F1D in [1..2]) then begin
      A.F1D := 2;
      if F1C in [2..3] then begin
        Ok := True;
        for I := 0 to dep_005BAB34 - 1 do
          if dep_005BAAE0(I).F1D <> 2 then begin
            Ok := False;
            Break;
          end;
        if Ok then begin
          try
            M := dep_005B3D08;
            M.dep_005B4544($461);
            dep_005BA5C8(M, nil, True);
          finally
            M.dep_005B3D2C;
          end;
        end else begin
          if dep_00736B08.F10 <> A.F10 then v48(A);
        end;
      end else begin
        if dep_00736B08.F10 <> A.F10 then v48(A);
      end;
    end;
  end else if Msg.dep_005B3DE8 = $461 then begin
    if FE8 = 2 then begin
      FE8 := 3;
      v40;
    end;
  end;
  dep_005BA6E4(A, Msg);
end;
end.
