unit GB00723748;
interface
uses Classes;
type
TL14 = class;
TQ = class(TObject)
  Pad0: array[0..$19-5] of Byte;
  F19: Boolean;
  Pad1: array[0..1] of Byte;
  F1C: Integer;
  F20: Integer;
  Pad2: array[0..$7C-$24-1] of Byte;
  F7C: Boolean;
  procedure dep_00755F30(A: TL14; B: Integer; X, Y, Ang, P7, P8: Single);
  procedure dep_0075C228(A: TL14; B: Integer; X, Y, Ang: Single);
  function dep_0075C370: Integer;
end;
TFound = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
end;
TFinder = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00730294(K: Integer): TFound;
end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TQ;
  F10: Single;
  F14: Single;
  F18: Single;
  Pad1: array[0..7] of Byte;
  F24: Single;
  F28: Single;
  Pad2: array[0..7] of Byte;
  F34: Single;
  F38: Single;
  F3C: Boolean;
  F3D: Boolean;
  F3E: Boolean;
  F3F: Boolean;
  F40: Boolean;
  F41: Boolean;
  F42: Boolean;
  F43: Boolean;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Single;
  Pad3: array[0..3] of Byte;
  F5C: TFinder;
end;
TItems = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00730944(I: Integer): TItem;
end;
TSink = class(TObject)
  procedure dep_00890D34(A: Integer; V: Single);
end;
TEl = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TSink;
end;
TL14 = class(TObject)
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TEl;
end;
TFactory = class(TObject)
  function dep_0078F90C(I: Integer): TL14;
end;
TP10 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TFactory;
end;
TP4 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  Pad1: array[0..$34-$24-1] of Byte;
  F34: Integer;
end;
TE8 = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: Single;
end;
TOwner = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad1: array[0..$E8-$DC-1] of Byte;
  FE8: TE8;
end;
TCellObj = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TCellRow = array of TCellObj;
TSingleRow = array of Single;
TP = class(TObject)
  F4: TP4;
  Pad0: array[0..$10-$8-1] of Byte;
  F10: TP10;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: Integer;
  F24: Integer;
  Pad2: array[0..3] of Byte;
  F2C: Boolean;
  Pad3: array[0..2] of Byte;
  F30: Single;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  Pad4: array[0..$60-$40-1] of Byte;
  F60: Integer;
  Pad5: array[0..3] of Byte;
  F68: TNotifyEvent;
  Pad6: array[0..$8C-$70-1] of Byte;
  F8C: array of TCellRow;
  Pad7: array[0..$98-$90-1] of Byte;
  F98: array of TSingleRow;
  function dep_0071D89C: TOwner;
  function dep_00728200(I: Integer): Integer;
  function dep_007281BC: Single;
  function dep_00722B48(X, Y: Integer): Boolean;
  procedure dep_0071E200(X, Y: Integer; var A, B: Integer);
  function dep_007231B8(X, Y: Integer; It: TItem): Boolean;
  function dep_007226C8(A, B, C, D: Integer; E, F: Single): Boolean;
  function dep_007227EC(X, Y: Integer; Q: TQ; Flag: Boolean; Ang: Single): Boolean;
  function dep_007233B8(A, B, C, D: Integer): Single;
  procedure dep_007229AC(X, Y: Integer; Q: TQ; Flag: Boolean; Ang: Single);
  procedure sub_00723748(B: TItems);
end;
function dep_00439FEC(X: Extended): Integer;
function dep_004A6A5C(X: Single): Integer;
function dep_004A6D18(A, B: Integer): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
procedure TQ.dep_00755F30(A: TL14; B: Integer; X, Y, Ang, P7, P8: Single); begin end;
procedure TQ.dep_0075C228(A: TL14; B: Integer; X, Y, Ang: Single); begin end;
function TQ.dep_0075C370: Integer; begin Result := 0; end;
function TFinder.dep_00730294(K: Integer): TFound; begin Result := nil; end;
function TItems.dep_00730944(I: Integer): TItem; begin Result := nil; end;
procedure TSink.dep_00890D34(A: Integer; V: Single); begin end;
function TL14.dep_0078EDEC: Integer; begin Result := 0; end;
function TL14.dep_0078E3E8(I: Integer): TEl; begin Result := nil; end;
function TFactory.dep_0078F90C(I: Integer): TL14; begin Result := nil; end;
function TP.dep_0071D89C: TOwner; begin Result := nil; end;
function TP.dep_00728200(I: Integer): Integer; begin Result := 0; end;
function TP.dep_007281BC: Single; begin Result := 0; end;
function TP.dep_00722B48(X, Y: Integer): Boolean; begin Result := False; end;
procedure TP.dep_0071E200(X, Y: Integer; var A, B: Integer); begin end;
function TP.dep_007231B8(X, Y: Integer; It: TItem): Boolean; begin Result := False; end;
function TP.dep_007226C8(A, B, C, D: Integer; E, F: Single): Boolean; begin Result := False; end;
function TP.dep_007227EC(X, Y: Integer; Q: TQ; Flag: Boolean; Ang: Single): Boolean; begin Result := False; end;
function TP.dep_007233B8(A, B, C, D: Integer): Single; begin Result := 0; end;
procedure TP.dep_007229AC(X, Y: Integer; Q: TQ; Flag: Boolean; Ang: Single); begin end;
procedure TP.sub_00723748(B: TItems);
var
  Ofs, PW, PH: Integer;
  L14: TL14;
  L18, L1C: Integer;
  Cnt: Integer;
  L24, L28: Integer;
  Y: Integer;
  Found, Done, Saved: Boolean;
  L34, L38, L3C, L40, L44, L48: Single;
  X, I: Integer;
  It: TItem;
  T: TFound;
  function dep_0072344C(W, H, PX, PY: Integer; Q: TItem): Boolean;
  var X0, X1, Y0, Y1: Single;
  begin
    Result := False;
    if (W > F20) or (H > F24) then Exit;
    X0 := W div 2;
    Y0 := H div 2;
    X1 := F20 - W div 2;
    Y1 := F24 - H div 2;
    if X0 > X1 then Exit;
    if Y0 > Y1 then Exit;
    if not dep_004A6B30(PX, X0, X1) then Exit;
    if not dep_004A6B30(PY, Y0, Y1) then Exit;
    if Q.F3C and Q.F3D then
    begin
      Result := True;
      Exit;
    end;
    if Q.F3C then
    begin
      if Q.F40 then
        Result := dep_004A6B30(PX, Ofs, Ofs + PW) and dep_004A6B30(PY, Ofs, Ofs + PH)
      else
        Result := dep_004A6B30(PX, Ofs + Q.FC.F1C div 2, Ofs + PW - Q.FC.F1C div 2)
          and dep_004A6B30(PY, Ofs + Q.FC.F20 div 2, Ofs + PH - Q.FC.F20 div 2);
      Exit;
    end;
    if Q.F3D then
      if not (dep_004A6B30(PX, Ofs - W div 2, Ofs + PW + W div 2)
        and dep_004A6B30(PY, Ofs - H div 2, Ofs + PH + H div 2)) then
        Result := True;
  end;
begin
  PW := dep_0071D89C.FD4;
  PH := dep_0071D89C.FD8;
  if F2C then
    Ofs := dep_00439FEC(dep_0071D89C.FE8.F118)
  else
    Ofs := 0;
  L14 := F10.F60.dep_0078F90C(F4.F34);
  while True do
  begin
    F60 := dep_004A6A5C((F38 + F34) / F3C * 75) + 25;
    if Assigned(F68) then F68(Self);
    X := dep_00728200(B.FC);
    Found := False;
    if (B.dep_00730944(X).F4C < B.dep_00730944(X).F44) or (B.dep_00730944(X).F50 < B.dep_00730944(X).F48) then
      Found := True
    else
      for I := X to B.FC + X - 1 do
      begin
        B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; 
        if (B.dep_00730944(I mod B.FC).F4C < B.dep_00730944(I mod B.FC).F44)
          or (B.dep_00730944(I mod B.FC).F50 < B.dep_00730944(I mod B.FC).F48) then
        begin
          Found := True;
          X := I mod B.FC;
          Break;
        end;
      end;
    if not Found then Exit;
    It := B.dep_00730944(X);
    if (It.F4C >= It.F44) and (It.F50 >= It.F48) then Continue;
    Done := False;
    Cnt := 0;
    Inc(It.F4C);
    Inc(It.F50);
    while not Done do
    begin
      X := dep_00728200(F20);
      Y := dep_00728200(F24);
      if It.FC.F7C then
      begin
        L44 := dep_007281BC;
        L48 := dep_007281BC;
      end
      else
      begin
        L44 := 0;
        L48 := 0;
      end;
      if not ((dep_00722B48(X, Y) and (It.F4C <= It.F44)) or (not dep_00722B48(X, Y) and (It.F50 <= It.F48))) then
        Continue;
      if It.F43 then
        L34 := dep_00728200(4) * Pi / 2
      else
        L34 := 0;
      if dep_004A6A5C(2 * L34 / Pi) mod 2 = 0 then
        with It.FC do
        begin
          L24 := F1C;
          L28 := F20;
        end
      else
        with It.FC do
        begin
          L24 := F20;
          L28 := F1C;
        end;
      if not dep_0072344C(L24, L28, X, Y, It) then Continue;
      dep_0071E200(X, Y, L18, L1C);
      if It.F5C.FC = 0 then
        L38 := It.F18
      else
      begin
        T := It.F5C.dep_00730294(F8C[L18][L1C].FC);
        if T <> nil then
          L38 := T.FC
        else
          L38 := It.F18;
      end;
      if L38 / It.F54 <= dep_007281BC then Continue;
      if F4.F20 < Cnt then Break;
      Inc(Cnt);
      L3C := F98[X][Y] - F30;
      if It.F10 >= L3C then Continue;
      if It.F14 <= L3C then Continue;
      if dep_007231B8(X, Y, It) then Continue;
      if not dep_007226C8(X - It.FC.F1C div 2, X + It.FC.F1C div 2, Y - It.FC.F20 div 2, Y + It.FC.F20 div 2,
        It.F24, It.F28) then Continue;
      if not dep_007227EC(X, Y, It.FC, It.F3E, L34) then Continue;
      if It.F3F and not dep_00722B48(X, Y) then
      begin
        with It.FC do
        begin
          Saved := F19;
          F19 := False;
          if It.F41 then
            dep_00755F30(L14, 0, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34, It.F34, It.F38)
          else
            dep_0075C228(L14, 0, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34);
        end;
        It.FC.F19 := Saved;
      end
      else
      begin
        if It.F41 then
          It.FC.dep_00755F30(L14, 0, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34, It.F34, It.F38)
        else
          It.FC.dep_0075C228(L14, 0, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34);
        L40 := dep_007233B8(Integer(Cardinal(X)) - It.FC.F1C div 2, Integer(Cardinal(X)) + It.FC.F1C div 2, Y - It.FC.F20 div 2, Y + It.FC.F20 div 2);
        if not dep_00722B48(X, Y) and It.FC.F19 and (It.FC.dep_0075C370 = 1) then
          L14.dep_0078E3E8(L14.dep_0078EDEC - 1).F44.dep_00890D34(1, L40);
      end;
      if dep_00722B48(X, Y) then
        It.F50 := dep_004A6D18(It.F50 - 1, 0)
      else
        It.F4C := dep_004A6D18(It.F4C - 1, 0);
      dep_007229AC(X, Y, It.FC, It.F3E, L34);
      Done := True;
      if dep_00722B48(X, Y) then
        Inc(F34)
      else
        Inc(F38);
    end;
  end;
end;
end.
