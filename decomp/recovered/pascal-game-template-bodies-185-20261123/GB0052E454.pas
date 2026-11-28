//keep ["TC0051CAB0"]
unit GB0052E454;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TOb = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
public
  Pad0: array[0..$B] of Byte;
  F10: TS;
  Pad1: array[0..2] of Byte;
  F14: Integer;
end;
TC0051CAB0 = class(TOb)
  Pad2: array[0..$5F] of Byte;
  F78: Integer;
  F7C: Integer;
end;
TR = packed record V: Integer; end;
TSub = packed record
  F0: Byte;
  Pad0: array[0..7] of Byte;
  F9: TR;
  FD: TR;
  Pad1: array[0..2] of Byte;
  F14: TOb;
  F18: Byte;
end;
PSub = ^TSub;
TItem = packed record
  A: TSub;
  B: TSub;
  Pad: array[0..6] of Byte;
end;
PItem = ^TItem;
TItems = array[0..0] of TItem;
PItems = ^TItems;
TV = class(TObject)
  F4: PItems;
  F8: Integer;
  function sub_0052E454: Boolean;
end;
function dep_0051B4EC(var R: TR): Integer;
procedure dep_0051B4DC(var R: TR; V: Integer);
function dep_0051F254(O: TOb): Boolean;
implementation
procedure TOb.V0; begin end; procedure TOb.V1; begin end;
function TOb.V2: Integer; begin Result := 0; end;
function dep_0051B4EC(var R: TR): Integer; begin Result := 0; end;
procedure dep_0051B4DC(var R: TR; V: Integer); begin end;
function dep_0051F254(O: TOb): Boolean; begin Result := False; end;
{$R-}
function TV.sub_0052E454: Boolean;
var I: Integer; P: PItem; B: Byte; X: Integer; R: TOb; Q: PSub; K: Integer;
begin
  Result := False;
  for I := F8 - 1 downto 0 do begin
    P := @F4^[I];
    Q := @P^.A;

    for K := 1 to 2 do begin
      B := Q^.F18;
      if B in [5..7] then begin
          if not (e2 in Q^.F14.F10) then
            Exit;
          if B = 6 then
            X := Q^.F14.V2 * dep_0051B4EC(Q^.FD)
          else if B = 7 then
            X := Q^.F14.V2 + dep_0051B4EC(Q^.FD)
          else
            X := Q^.F14.V2;
          dep_0051B4DC(Q^.FD, X);
          Q^.F18 := 0;
        end else if B in [8..9] then begin
          if not (Q^.F14 is TC0051CAB0) then
            Exit;
          if not (e2 in Q^.F14.F10) then
            Exit;
          if B = 8 then
            X := TC0051CAB0(Q^.F14).F78
          else
            X := TC0051CAB0(Q^.F14).F7C;
          dep_0051B4DC(Q^.FD, X);
          Q^.F18 := 0;
        end else if B = 4 then begin
          if not dep_0051F254(Q^.F14) then
            Exit;
          R := Q^.F14;
          if not (e1 in R.F10) then
            Exit;
          if Q^.F0 = 2 then
            X := dep_0051B4EC(Q^.F9) + R.F14
          else
            X := dep_0051B4EC(Q^.FD) + R.F14;
          if Q^.F0 = 2 then
            dep_0051B4DC(Q^.F9, X)
          else
            dep_0051B4DC(Q^.FD, X);
          Q^.F18 := 0;
        end;
      Q := @P^.B;
    end;
    K := K; K := K; K := K; 
  end;
  Result := True;
end;
end.
