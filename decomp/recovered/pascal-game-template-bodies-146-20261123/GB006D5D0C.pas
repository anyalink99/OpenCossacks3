unit GB006D5D0C;
interface
type
TM = array[0..15] of Single;
TA0 = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: Byte;
  Pad1: array[0..$144-$ED-1] of Byte;
  F144: TObject;
  function dep_005530DC(I: Integer): TM;
end;
TA4 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..$B4-$A4-1] of Byte;
  FB4: Integer;
  FB8: Single;
  FBC: Integer;
  Pad2: array[0..7] of Byte;
  FC8: Integer;
  FCC: Integer;
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA4;
end;
TV006D5D0C = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  function dep_004CC5C8: TObject;
  procedure sub_006D5D0C;
end;
function dep_004F8010(O: TObject): Integer;
function dep_004A6E64(V, Lo, Hi: Single): Single;
function dep_004A2C34(const A, B: TM; T: Single): TM;
implementation
procedure U(const X); begin end;
function TA0.dep_005530DC(I: Integer): TM; begin end;
function TV006D5D0C.dep_004CC5C8: TObject; begin Result := nil; end;
function dep_004F8010(O: TObject): Integer; begin Result := 0; end;
function dep_004A6E64(V, Lo, Hi: Single): Single; begin Result := 0; end;
function dep_004A2C34(const A, B: TM; T: Single): TM; begin end;
procedure TV006D5D0C.sub_006D5D0C;
var L4: TC007C3160; L44: TM; T: Single; M1, M2: TM;
  procedure dep_006D5C0C(X: TObject);
  begin
    U(L4); U(L44); U(Self);
  end;
begin
  if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
    L4 := TC007C3160(dep_004CC5C8);
    with L4.FA4.FA0 do
    if (FEC = 3) and (dep_004F8010(F144) > 0) then begin
      with L4.FA4 do begin
        if FBC > -1 then begin
          T := dep_004A6E64((FCC - (FBC + FB8)) / (FCC - FC8), 0, 1);
          M1 := FA0.dep_005530DC(FB4);
          M2 := FA0.dep_005530DC(FBC);
          L44 := dep_004A2C34(M1, M2, T);
        end else
          L44 := FA0.dep_005530DC(FB4);
        dep_006D5C0C(L4);
      end;
    end;
  end;
end;
end.
