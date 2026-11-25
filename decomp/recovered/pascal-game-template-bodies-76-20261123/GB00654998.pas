unit GB00654998;
interface
type
TSet8 = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TD4 = class(TObject)
  F4: TSet8;
end;
TC007C3160 = class(TObject)
  function dep_007C7EAC: Boolean;
end;
TOb = class(TC007C3160)
  Pad0: array[0..$B0-$4-1] of Byte;
  FB0: TObject;
  Pad1: array[0..$D4-$B4-1] of Byte;
  FD4: TD4;
  Pad2: array[0..$170-$D8-1] of Byte;
  F170: Integer;
  Pad3: array[0..$188-$174-1] of Byte;
  F188: Integer;
  procedure dep_007CEE7C(M: Integer);
end;
T50 = class(TObject)
  procedure dep_008638E0(P: Integer);
  function dep_008642F8(P: Integer): Integer;
end;
TG = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: T50;
  function dep_00705D48: Boolean;
  function dep_00705D38: TOb;
end;
function dep_00705944: TG;
procedure sub_00654998(P1, P2, P3, P4, P5, P6, P7: Integer); stdcall;
implementation
function TC007C3160.dep_007C7EAC: Boolean; begin end;
procedure TOb.dep_007CEE7C(M: Integer); begin end;
procedure T50.dep_008638E0(P: Integer); begin end;
function T50.dep_008642F8(P: Integer): Integer; begin end;
function TG.dep_00705D48: Boolean; begin end;
function TG.dep_00705D38: TOb; begin end;
function dep_00705944: TG; begin end;
procedure sub_00654998(P1, P2, P3, P4, P5, P6, P7: Integer); stdcall;
var O: TOb; M, N: Integer; Q: TObject;
begin
  if dep_00705944.dep_00705D48 then
  begin
    O := dep_00705944.dep_00705D38;
    M := O.F188;
    if O.dep_007C7EAC then
    begin
      N := O.F170;
      if N > 1 then
      begin
        O.dep_007CEE7C(M and not P1);
        case N of
          3: dep_00705944.F50.dep_008638E0(P4);
          4:
            begin
              Q := O.FB0;
              if not (Q is TC007C3160) then Q := nil;
              if (Q <> nil) and TC007C3160(Q).dep_007C7EAC then
                dep_00705944.F50.dep_008638E0(P5)
              else
                dep_00705944.F50.dep_008638E0(P4);
            end;
          2:
            begin
              Q := O.FB0;
              if not (Q is TC007C3160) then Q := nil;
              if (Q = nil) or not TC007C3160(Q).dep_007C7EAC then
                dep_00705944.F50.dep_008638E0(P4);
            end;
        end;
        if e1 in O.FD4.F4 then O.FD4.F4 := O.FD4.F4 - [e1];
      end
      else
      begin
        if dep_00705944.F50.dep_008642F8(P3) <> 0 then
        begin
          dep_00705944.F50.dep_008638E0(P7);
          if e1 in O.FD4.F4 then O.FD4.F4 := O.FD4.F4 - [e1];
        end;
      end;
    end
    else if P2 and M <> 0 then
      dep_00705944.F50.dep_008638E0(P6);
  end;
end;
end.
