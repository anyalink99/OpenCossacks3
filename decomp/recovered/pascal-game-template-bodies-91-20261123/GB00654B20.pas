unit GB00654B20;
interface
type
TS8 = set of 0..7;
TC007C3160 = class(TObject)
  function dep_007C7EAC: Boolean;
end;
TF = class(TObject)
  F4: TS8;
end;
TU = class(TC007C3160)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TObject;
  Pad1: array[0..$D4-$B4-1] of Byte;
  FD4: TF;
  Pad2: array[0..$170-$D8-1] of Byte;
  F170: Integer;
  Pad3: array[0..$188-$174-1] of Byte;
  F188: Integer;
  procedure dep_007CEE7C(V: Integer);
end;
TH = class(TObject)
  procedure dep_008638E0(V: Integer);
  function dep_008642F8(V: Integer): Integer;
end;
TG = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TH;
  function dep_00705D48: Boolean;
  function dep_00705D38: TU;
end;
function dep_00705944: TG;
procedure sub_00654B20(Mask, P2, Lo, Hi, P5, P6, P7: Integer); stdcall;
implementation
function TC007C3160.dep_007C7EAC: Boolean; begin Result := False; end;
procedure TU.dep_007CEE7C(V: Integer); begin end;
procedure TH.dep_008638E0(V: Integer); begin end;
function TH.dep_008642F8(V: Integer): Integer; begin Result := 0; end;
function TG.dep_00705D48: Boolean; begin Result := False; end;
function TG.dep_00705D38: TU; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00654B20(Mask, P2, Lo, Hi, P5, P6, P7: Integer); stdcall;
var U: TU; Flags, K, V: Integer; S: TObject;
begin
  if dep_00705944.dep_00705D48 then
  begin
    U := dep_00705944.dep_00705D38;
    if U.dep_007C7EAC then
    begin
      Flags := U.F188;
      K := U.F170;
      if K > 1 then
      begin
        U.dep_007CEE7C(not Mask and Flags);
        case K of
          3: dep_00705944.F50.dep_008638E0(P5);
          4:
            begin
              S := U.FB0;
              if not (S is TC007C3160) then S := nil;
              if (S <> nil) and TC007C3160(S).dep_007C7EAC then
                dep_00705944.F50.dep_008638E0(P6)
              else
                dep_00705944.F50.dep_008638E0(P5);
            end;
          2:
            begin
              S := U.FB0;
              if not (S is TC007C3160) then S := nil;
              if (S = nil) or not TC007C3160(S).dep_007C7EAC then
                dep_00705944.F50.dep_008638E0(P5);
            end;
        end;
        if 1 in U.FD4.F4 then U.FD4.F4 := U.FD4.F4 - [1];
      end
      else
      begin
        U.dep_007CEE7C(not Mask and Flags);
        V := dep_00705944.F50.dep_008642F8(P2);
        if (V >= Lo) and (V <= Hi) then
          dep_00705944.F50.dep_008638E0(P7);
      end;
    end;
  end;
end;
end.
