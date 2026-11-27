unit GB0052FBAC;
interface
type
TToken = packed record Pad0: array[0..$13] of Byte; F14: Integer; Pad1: array[0..$37-$18] of Byte; F38: Byte; end;
TTA = packed array[0..0] of TToken;
TR12 = record F0, F4, F8: Integer; end;
TA1 = class(TObject)
  F4, F8: Integer;
  procedure dep_00529180;
  function dep_0052D32C(X, Y: Integer): Boolean;
end;
TTL = class(TObject)
  F4: ^TTA;
  F8: Integer;
  function dep_00529194(I: Integer; A: TA1): Boolean;
  function dep_00529268(const T: TToken; I: Integer): Boolean;
end;
TL1 = class(TObject)
  F4, F8, FC: Integer;
  procedure dep_0052F268(I: Integer);
  function dep_0052F28C(I: Integer): TR12;
  procedure dep_0052F26C;
  procedure dep_0052F200(X, Y: Integer);
end;
TS = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TA1;
  function dep_0052F560: Integer;
  function dep_0052F6A4(X: Integer; var B: Boolean): Boolean;
  function dep_0052F96C(X: Integer): Boolean;
  function dep_0052F644(P: TTL; X: Integer; var Y: Integer): Integer;
  function dep_00530E4C: Integer;
  function dep_00530F90(X: Integer): Boolean;
  function dep_00530E8C(X: Integer): Boolean;
  function sub_0052FBAC(P1: TL1; P2: TTL; A1: TA1; A2: Integer; var A3: Integer): Boolean;
end;
implementation
procedure TA1.dep_00529180; begin end;
function TA1.dep_0052D32C(X, Y: Integer): Boolean; begin Result := False; end;
function TTL.dep_00529194(I: Integer; A: TA1): Boolean; begin Result := False; end;
function TTL.dep_00529268(const T: TToken; I: Integer): Boolean; begin Result := False; end;
procedure TL1.dep_0052F268(I: Integer); begin end;
function TL1.dep_0052F28C(I: Integer): TR12; begin end;
procedure TL1.dep_0052F26C; begin end;
procedure TL1.dep_0052F200(X, Y: Integer); begin end;
function TS.dep_0052F560: Integer; begin Result := 0; end;
function TS.dep_0052F6A4(X: Integer; var B: Boolean): Boolean; begin Result := False; end;
function TS.dep_0052F96C(X: Integer): Boolean; begin Result := False; end;
function TS.dep_0052F644(P: TTL; X: Integer; var Y: Integer): Integer; begin Result := 0; end;
function TS.dep_00530E4C: Integer; begin Result := 0; end;
function TS.dep_00530F90(X: Integer): Boolean; begin Result := False; end;
function TS.dep_00530E8C(X: Integer): Boolean; begin Result := False; end;
function TS.sub_0052FBAC(P1: TL1; P2: TTL; A1: TA1; A2: Integer; var A3: Integer): Boolean;
var LC, L10, L14, L18, L1C, L20, L24: Integer; L25: Boolean; T: TToken; I, Q: Integer;
begin
  if A3 >= P2.F8 then begin
    Result := True;
    Exit;
  end;
  Result := False;
  if P2.F4^[A3].F38 <> 4 then Exit;
  LC := A3 + 1;
  while LC < P2.F8 do begin
    if P2.F4^[LC].F38 = 4 then begin
      P1.dep_0052F268(LC);
      if not sub_0052FBAC(P1, P2, A1, P2.F4^[LC].F14, LC) then Exit;
    end else if P2.F4^[LC].F38 = 3 then begin
      L14 := P2.F4^[LC].F14;
      A1.dep_00529180;
      L10 := Integer(F20);
      F20 := A1;
      L25 := False;
      if not F20.dep_0052D32C(dep_0052F560, L14) then Exit;
      if not dep_0052F6A4(L14, L25) then Exit;
      F20 := TA1(L10);
      if not P2.dep_00529194(LC, A1) then Exit;
      LC := LC + A1.F8;
      if L25 then P1.dep_0052F200(L14, LC);
    end else if P2.F4^[LC].F38 = 5 then begin
      A1.dep_00529180;
      L10 := Integer(F20);
      F20 := A1;
      for I := P1.F8 - 1 downto 0 do begin
        if P1.dep_0052F28C(I).F8 <> P1.FC then Break;
        L14 := P1.dep_0052F28C(I).F0;
        if not dep_0052F96C(L14) then Exit;
      end;
      F20 := TA1(L10);
      if not P2.dep_00529194(LC, A1) then Exit;
      A3 := A1.F8 + LC;
      P1.dep_0052F26C;
      Result := True;
      Exit;
    end else if P2.F4^[LC].F38 = 1 then begin
      A1.dep_00529180;
      L10 := Integer(F20);
      F20 := A1;
      for I := P1.F8 - 1 downto 0 do begin
        L14 := P1.dep_0052F28C(I).F0;
        if not dep_0052F96C(L14) then Exit;
      end;
      F20 := TA1(L10);
      if not P2.dep_00529194(LC, A1) then Exit;
      LC := LC + A1.F8;
    end else if P2.F4^[LC].F38 = 6 then begin
      L18 := dep_0052F644(P2, P2.F4^[LC].F14, L1C);
      if L18 < 0 then Exit;
      A1.dep_00529180;
      L10 := Integer(F20);
      F20 := A1;
      for I := P1.F8 - 1 downto 0 do begin
        if P1.dep_0052F28C(I).F8 < L18 then Break;
        if P1.dep_0052F28C(I).F8 = L18 then
          if P1.dep_0052F28C(I).F4 < L1C then Continue;
        L14 := P1.dep_0052F28C(I).F0;
        if not dep_0052F96C(L14) then Exit;
      end;
      F20 := TA1(L10);
      if not P2.dep_00529194(LC, A1) then Exit;
      LC := LC + A1.F8;
    end else if P2.F4^[LC].F38 = 7 then begin
      L18 := dep_0052F644(P2, P2.F4^[LC].F14, L1C);
      if L18 < 0 then Exit;
      A1.dep_00529180;
      Q := dep_00530E4C;
      T := P2.F4^[LC];
      L24 := T.F14;
      T.F14 := Q;
      if not P2.dep_00529268(T, LC) then Exit;
      L10 := Integer(F20);
      F20 := A1;
      L20 := dep_00530E4C;
      if not dep_00530F90(L20) then Exit;
      if not dep_00530E8C(Q) then Exit;
      for I := P1.F8 - 1 downto 0 do begin
        if P1.dep_0052F28C(I).F8 < L18 then Break;
        if P1.dep_0052F28C(I).F8 = L18 then
          if P1.dep_0052F28C(I).F4 < L1C then Continue;
        L14 := P1.dep_0052F28C(I).F0;
        if not dep_0052F96C(L14) then Exit;
      end;
      if not dep_00530F90(L24) then Exit;
      if not dep_00530E8C(L20) then Exit;
      F20 := TA1(L10);
      if not P2.dep_00529194(LC + 1, A1) then Exit;
      LC := LC + A1.F8;
    end;
    Inc(LC);
  end;
  Result := P1.FC = 0;
end;
end.
