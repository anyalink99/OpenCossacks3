unit GB0082C5C4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQ = class(TObject)
  F4: TVec3;
end;
TM = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: TVec3;
  F1C: Boolean;
  Pad1: array[0..$26] of Byte;
  F44: Integer;
  function dep_007D1CF8: Boolean;
  procedure dep_007D23CC(N: Integer);
  function dep_007D1E20: Integer;
  function dep_007D5A2C(N: Integer): TQ;
end;
TPos = class(TObject)
  function dep_00890D28: TVec3;
end;
TR = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: Single;
end;
TO_ = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TPos;
  Pad1: array[0..$83] of Byte;
  FCC: TM;
  Pad2: array[0..$C7] of Byte;
  F198: TR;
  function dep_007CE3C0: TObject;
end;
TV = class(TObject)
  F4: TO_;
  Pad0: array[0..7] of Byte;
  F10: Single;
  F14: Single;
  Pad1: array[0..$2B] of Byte;
  F44: Integer;
  Pad2: array[0..$B] of Byte;
  F54: TVec3;
  F60: TVec3;
  Pad3: array[0..$1B] of Byte;
  F88: Integer;
  Pad4: Byte;
  F8D: Boolean;
  Pad5: array[0..1] of Byte;
  F90: Integer;
  F94: Integer;
  F98: TO_;
  Pad6: array[0..3] of Byte;
  FA0: Integer;
  FA4: Boolean;
  FA5: Boolean;
  Pad7: array[0..1] of Byte;
  FA8: Integer;
  FAC: Integer;
  FB0: Boolean;
  procedure sub_0082C5C4;
end;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A29D0(const A, B: TVec3): Single;
implementation
function TM.dep_007D1CF8: Boolean; begin Result := False; end;
procedure TM.dep_007D23CC(N: Integer); begin end;
function TM.dep_007D1E20: Integer; begin Result := 0; end;
function TM.dep_007D5A2C(N: Integer): TQ; begin Result := nil; end;
function TPos.dep_00890D28: TVec3; begin end;
function TO_.dep_007CE3C0: TObject; begin Result := nil; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
procedure TV.sub_0082C5C4;
var S1, S2: Single; V1, V2, V3, V4: TVec3; O: TO_; M: TM;
begin
  O := F4;
  M := O.FCC;
  if not M.F1C then begin
    F98 := nil;
    F88 := 0;
    FB0 := False;
  end else if F98 <> nil then begin
    if (O.dep_007CE3C0 = nil) or (F98.FCC.dep_007D1CF8 and
      (dep_005103E0(F98.F44.dep_00890D28, O.FCC.F10) > (F10 + F98.F198.F10) * F14)) then begin
      O.FCC.dep_007D23CC(0);
      F98 := nil;
      F90 := 0;
      F94 := 0;
    end else begin
      V1 := dep_004A2504(O.FCC.F10, F98.F44.dep_00890D28);
      V1.Y := 0;
      V2 := dep_004A2504(F54, F98.F44.dep_00890D28);
      V2.Y := 0;
      S1 := dep_004A2A60(V1, V2).Y;
      V2 := dep_004A2504(F60, F98.F44.dep_00890D28);
      V1.Y := 0;
      S2 := dep_004A2A60(V1, V2).Y;
      if S1 * S2 < 0 then begin
        O.FCC.dep_007D23CC(0);
        F98 := nil;
        F90 := 0;
        F94 := 0;
      end;
    end;
  end else if FB0 then begin
    if M.dep_007D1E20 > 0 then
      V3 := dep_004A2504(O.FCC.dep_007D5A2C(O.FCC.F44).F4, O.F44.dep_00890D28);
    V3.Y := 0;
    dep_004A328C(V3);
    V4 := dep_004A2504(O.FCC.F10, O.F44.dep_00890D28);
    V4.Y := 0;
    dep_004A328C(V4);
    if dep_004A29D0(V3, V4) < 0 then begin
      O.FCC.dep_007D23CC(0);
      FB0 := False;
    end;
  end;
  FA0 := 0;
  FA8 := 0;
  FAC := 0;
  FA4 := False;
  FA5 := False;
  F44 := 0;
  F8D := True;
end;
end.
