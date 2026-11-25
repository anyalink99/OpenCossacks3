unit GB00654854;
interface
type
TS = set of 0..7;
TQ = class(TObject)
  F4: TS;
end;
TOb = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: TObject;
  Pad1: array[0..31] of Byte;
  FD4: TQ;
  Pad2: array[0..151] of Byte;
  F170: Integer;
  Pad3: array[0..19] of Byte;
  F188: Integer;
  function dep_007C7EAC: Boolean;
  procedure dep_007CEE7C(M: Integer);
end;
TC007C3160 = class(TOb)
end;
TH = class(TObject)
  procedure dep_008638E0(P: Integer);
end;
TG = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TH;
  function dep_00705D48: Boolean;
  function dep_00705D38: TOb;
end;
function dep_00705944: TG;
procedure sub_00654854(P1, P2, P3, P4, P5: Integer); stdcall;
implementation
function TOb.dep_007C7EAC: Boolean; begin Result := False; end;
procedure TOb.dep_007CEE7C(M: Integer); begin end;
procedure TH.dep_008638E0(P: Integer); begin end;
function TG.dep_00705D48: Boolean; begin Result := False; end;
function TG.dep_00705D38: TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00654854(P1, P2, P3, P4, P5: Integer); stdcall;
var O: TOb; M, K: Integer; S: TObject;
begin
  if dep_00705944.dep_00705D48 then begin
    O := dep_00705944.dep_00705D38;
    M := O.F188;
    if O.dep_007C7EAC then begin
      K := O.F170;
      if K > 1 then begin
        O.dep_007CEE7C(M and not P1);
        case K of
          3: dep_00705944.F50.dep_008638E0(P3);
          4: begin
               S := O.FB0;
               if not (S is TC007C3160) then S := nil;
               if (S <> nil) and TC007C3160(S).dep_007C7EAC then
                 dep_00705944.F50.dep_008638E0(P4)
               else
                 dep_00705944.F50.dep_008638E0(P3);
             end;
          2: begin
               S := O.FB0;
               if not (S is TC007C3160) then S := nil;
               if (S = nil) or not TC007C3160(S).dep_007C7EAC then
                 dep_00705944.F50.dep_008638E0(P3);
             end;
        end;
        if 1 in O.FD4.F4 then
          O.FD4.F4 := O.FD4.F4 - [1];
      end;
    end else if (P2 and M) <> 0 then
      dep_00705944.F50.dep_008638E0(P5);
  end;
end;
end.
