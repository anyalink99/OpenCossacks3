//keep_classes ["TC007C3160"]
unit GB00654C84;
interface
type
TS = set of 0..7;
TWD4 = class(TObject)
  F4: TS;
end;
TW1 = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TW1;
  Pad1: array[0..$D4-$B4-1] of Byte;
  FD4: TWD4;
  Pad2: array[0..$170-$D8-1] of Byte;
  F170: Integer;
  Pad3: array[0..$188-$174-1] of Byte;
  F188: Integer;
  function dep_007C7EAC: Boolean;
  procedure dep_007CEE7C(M: Integer);
end;
TC007C3160 = class(TW1)
end;
TW50 = class(TObject)
  procedure dep_008638E0(I: Integer);
  function dep_008642F8(I: Integer): Integer;
end;
TG = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TW50;
  function dep_00705D48: Boolean;
  function dep_00705D38: TW1;
end;
function dep_00705944: TG;
procedure sub_00654C84(P1, P2, P3, P4, P5, P6, P7, P8, P9: Integer); stdcall;
implementation
function TW1.dep_007C7EAC: Boolean; begin Result := False; end;
procedure TW1.dep_007CEE7C(M: Integer); begin end;
procedure TW50.dep_008638E0(I: Integer); begin end;
function TW50.dep_008642F8(I: Integer): Integer; begin Result := 0; end;
function TG.dep_00705D48: Boolean; begin Result := False; end;
function TG.dep_00705D38: TW1; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00654C84(P1, P2, P3, P4, P5, P6, P7, P8, P9: Integer); stdcall;
var O: TW1; M, N, X: Integer; Q: TW1;
begin
  if dep_00705944.dep_00705D48 then begin
    O := dep_00705944.dep_00705D38;
    if O.dep_007C7EAC then begin
      M := O.F188;
      N := O.F170;
      if N > 1 then begin
        O.dep_007CEE7C(M and not P1);
        case N of
          3: dep_00705944.F50.dep_008638E0(P6);
          4: begin
               Q := O.FB0;
               if not (Q is TC007C3160) then Q := nil;
               if (Q <> nil) and Q.dep_007C7EAC then
                 dep_00705944.F50.dep_008638E0(P7)
               else
                 dep_00705944.F50.dep_008638E0(P6);
             end;
          2: begin
               Q := O.FB0;
               if not (Q is TC007C3160) then Q := nil;
               if (Q = nil) or not Q.dep_007C7EAC then
                 dep_00705944.F50.dep_008638E0(P6);
             end;
        end;
        if 1 in O.FD4.F4 then
          O.FD4.F4 := O.FD4.F4 - [1];
      end else begin
        O.dep_007CEE7C(M and not P1);
        X := dep_00705944.F50.dep_008642F8(P2);
        if (X >= P4) and (X <= P5) then
          dep_00705944.F50.dep_008638E0(P8);
        if dep_00705944.F50.dep_008642F8(P3) <> 0 then
          dep_00705944.F50.dep_008638E0(P9);
      end;
    end;
  end;
end;
end.
