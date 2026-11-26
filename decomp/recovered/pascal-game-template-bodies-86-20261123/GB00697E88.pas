unit GB00697E88;
//sym sub_00697E88
interface
type
TVec3 = record X, Y, Z: Single; end;
TI = class(TObject)
  function dep_007B55D0(const A, B: TVec3; S: Single): Boolean;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TS = class(TObject)
  F4: Integer;
  F8: TL;
end;
TQ = class(TObject)
  function dep_0078A03C(P: Integer): TS;
end;
TO1 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TQ;
end;
TG = class(TObject)
  function dep_00706180(P: Integer): TO1;
end;
function sub_00697E88(P1, P2, P3: Integer; P4, P5, P6, P7: Single): Boolean; stdcall;
function dep_00705944: TG;
implementation
function dep_00705944: TG; begin Result := nil; end;
function TI.dep_007B55D0(const A, B: TVec3; S: Single): Boolean; begin Result := False; end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TQ.dep_0078A03C(P: Integer): TS; begin Result := nil; end;
function TG.dep_00706180(P: Integer): TO1; begin Result := nil; end;
function sub_00697E88(P1, P2, P3: Integer; P4, P5, P6, P7: Single): Boolean; stdcall;
var
  R1: TVec3;
  R2: TVec3;
  O: TO1;
  S: TS;
  B: Boolean;
begin
  O := dep_00705944.dep_00706180(P1);
  if O <> nil then begin
    S := O.F68.dep_0078A03C(P2);
    S := S;
    if S <> nil then begin
      if S.F8.FC > 0 then begin
        R1.X := P4; R1.Y := 0; R1.Z := P5;
        R2.X := P6; R2.Y := 0; R2.Z := P7;
        B := S.F8.dep_0089DF30(0).dep_007B55D0(R1, R2, 0.5);
      end else
        B := True;
    end;
  end else
    B := True;
  Result := B;
end;
end.
