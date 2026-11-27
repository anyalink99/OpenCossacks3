unit GB0052F96C;
interface
type
T5 = class(TObject) end;
T18 = class(TObject)
  Pd: array[0..$3C-5] of Byte; F3C: T18;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  function V8: Integer; virtual; abstract;
  function dep_005202F8: T5;
  function dep_0051F980: Integer;
  function dep_0051F2A8: Boolean;
  function dep_0051F36C: Boolean;
end;
TN = class(TObject)
  Pd: array[0..$18-5] of Byte; F18: T18;
  function dep_0051F3F4: Boolean;
  function dep_0051F3C8: Boolean;
end;
TNL = class(T18) function dep_0051F958(I: Integer): TN; end;
TZ = class(TObject) end;
T20 = class(TObject)
  function dep_00529FD4(Z: TZ; N: TN): Boolean;
  function dep_0052A074(Z: TZ; N: TN): Boolean;
  function dep_0052A34C(Z: TZ; N: TN): Boolean;
  function dep_0052A3E4(Z: TZ; N: TN; Q: T18): Boolean;
end;
TX = class(TObject)
  Pd: array[0..$20-5] of Byte; F20: T20; Pd2: Integer; F28: TN;
  function dep_005304F8(A: T5; N: TN): Boolean;
  function dep_0053066C: Boolean;
  function dep_0052F560: TZ;
  function dep_00530D0C(Q: T18; N: TN): Boolean;
  function sub_0052F96C(P: TN): Boolean;
end;
implementation
function T18.dep_005202F8: T5; begin Result := nil; end;
function T18.dep_0051F980: Integer; begin Result := 0; end;
function T18.dep_0051F2A8: Boolean; begin Result := False; end;
function T18.dep_0051F36C: Boolean; begin Result := False; end;
function TN.dep_0051F3F4: Boolean; begin Result := False; end;
function TN.dep_0051F3C8: Boolean; begin Result := False; end;
function TNL.dep_0051F958(I: Integer): TN; begin Result := nil; end;
function T20.dep_00529FD4(Z: TZ; N: TN): Boolean; begin Result := False; end;
function T20.dep_0052A074(Z: TZ; N: TN): Boolean; begin Result := False; end;
function T20.dep_0052A34C(Z: TZ; N: TN): Boolean; begin Result := False; end;
function T20.dep_0052A3E4(Z: TZ; N: TN; Q: T18): Boolean; begin Result := False; end;
function TX.dep_005304F8(A: T5; N: TN): Boolean; begin Result := False; end;
function TX.dep_0053066C: Boolean; begin Result := False; end;
function TX.dep_0052F560: TZ; begin Result := nil; end;
function TX.dep_00530D0C(Q: T18; N: TN): Boolean; begin Result := False; end;
function TX.sub_0052F96C(P: TN): Boolean;
label LX;
var R: record V: Boolean; end; I, C: Integer; E: TN; Q: T18;
begin
  R.V := False;
  if (P.F18.dep_005202F8 <> nil) or P.dep_0051F3F4 then
  begin
    if P.F18.dep_005202F8 <> nil then
    begin
      if not dep_005304F8(P.F18.dep_005202F8, P) then goto LX;
      if not dep_0053066C then goto LX;
    end;
    if P.dep_0051F3F4 then
      for I := P.F18.dep_0051F980 - 1 downto 0 do
      begin
        E := TNL(P.F18).dep_0051F958(I);
        Q := E.F18;
        if Q.dep_0051F2A8 or Q.dep_0051F36C or (Q.dep_005202F8 <> nil) then
        begin
          if not F20.dep_00529FD4(dep_0052F560, P) then goto LX;
          if not F20.dep_0052A074(dep_0052F560, E) then goto LX;
          if not dep_00530D0C(Q, E) then goto LX;
          E := F28;
          if not F20.dep_0052A34C(dep_0052F560, E) then goto LX;
          if not sub_0052F96C(E) then goto LX;
        end;
      end;
  end
  else if P.dep_0051F3C8 then
  begin
    Q := P.F18;
    while Q.dep_0051F36C do Q := Q.F3C;
    if Q.dep_005202F8 <> nil then
    begin
      C := P.F18.V8 div Q.V8;
      if not F20.dep_00529FD4(dep_0052F560, P) then goto LX;
      if not dep_00530D0C(Q, P) then goto LX;
      E := F28;
      if not F20.dep_0052A34C(dep_0052F560, E) then goto LX;
      for I := 0 to C - 1 do
      begin
        if not dep_005304F8(Q.dep_005202F8, E) then goto LX;
        if not dep_0053066C then goto LX;
        if C - 1 > I then
          if not F20.dep_0052A3E4(dep_0052F560, E, Q) then goto LX;
      end;
    end;
  end;
  R.V := True;
LX:
  Result := R.V;
end;
end.
