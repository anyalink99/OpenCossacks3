unit GB005DC27C;
interface
type
TR48 = record
  F0, F4, F8, FC, F10, F14, F18, F1C, F20, F24, F28, F2C: Single;
end;
TM = array[0..15] of Single;
TC = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TR48;
  FD0: TR48;
  procedure dep_00777C80(const X: TR48);
  function dep_00777D34: Single;
  function dep_00777D80: Single;
end;
TCC = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TR48;
  FFC: TR48;
end;
TB4 = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TCC;
end;
TB0 = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TR48;
  F118: TR48;
  F148: Byte;
  F149: Byte;
end;
T118 = class(TObject)
  Pad0: array[0..$E0-5] of Byte;
  FE0: TR48;
end;
T11C = class(TObject)
  Pad0: array[0..$19C-5] of Byte;
  F19C: TR48;
end;
TC4 = class(TObject)
  Pad0: array[0..$178-5] of Byte;
  F178: Single;
  F17C: Single;
end;
TP = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TB0;
  FB4: TB4;
  Pad1: array[0..$C4-$B8-1] of Byte;
  FC4: TC4;
  Pad2: array[0..$118-$C8-1] of Byte;
  F118: T118;
  F11C: T11C;
  Pad3: array[0..$144-$120-1] of Byte;
  F144: TC;
  procedure sub_005DC27C(const X: TR48);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFBBC(P: Cardinal; M: Pointer); stdcall;
implementation
procedure TC.dep_00777C80(const X: TR48); begin end;
function TC.dep_00777D34: Single; begin Result := 0; end;
function TC.dep_00777D80: Single; begin Result := 0; end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFBBC(P: Cardinal; M: Pointer); stdcall; begin end;
procedure TP.sub_005DC27C(const X: TR48);
var Q: TR48; QA: Pointer absolute Q; S34: Single; S34A: Integer absolute S34;
  S38: Single; S38A: Integer absolute S38; R: TR48; RA: Pointer absolute R; SA: Pointer absolute Self;
  M1: TM; M1A: Pointer absolute M1; M2: TM; M2A: Pointer absolute M2;
  A0, A4, A8, AC, B0: Single; A0A: Integer absolute A0; A4A: Integer absolute A4; A8A: Integer absolute A8;
  ACA: Integer absolute AC; B0A: Integer absolute B0;
  procedure dep_005DBE14;
  begin
    if (Q.F0 = S34) and (S38 = R.F0) and (M1[0] = M2[0]) and (A0 = A4) and (A8 = AC) and (B0 = 0) then
      F144.dep_00777C80(R);
  end;
begin
  dep_004AFD74($1701);
  dep_004AFDCC;
  dep_004AFD4C;
  F144.dep_00777C80(X);
  dep_004AFBBC($BA7, @M1);
  dep_004AFBBC($BA6, @M2);
  dep_005DBE14;
  FB4.FCC.FFC := R;
  FB0.F118 := R;
  F144.FD0 := R;
  dep_004AFDBC;
  dep_004AFD74($1700);
  dep_004AFBBC($BA7, @M1);
  dep_004AFBBC($BA6, @M2);
  dep_005DBE14;
  F144.FA0 := R;
  F11C.F19C := R;
  FB0.FE8 := R;
  FB4.FCC.FCC := R;
  FC4.F178 := S34;
  FC4.F17C := S38;
  F118.FE0 := R;
  if FB0.F149 <> 1 then
  begin
    R.F0 := -(F144.dep_00777D34 * 0.5);
    R.F4 := 0;
    R.F8 := -(F144.dep_00777D80 * 0.5);
    R.FC := F144.dep_00777D34 * 0.5;
    R.F10 := 0;
    R.F14 := -(F144.dep_00777D80 * 0.5);
    R.F18 := F144.dep_00777D34 * 0.5;
    R.F1C := 0;
    R.F20 := F144.dep_00777D80 * 0.5;
    R.F24 := -(F144.dep_00777D34 * 0.5);
    R.F28 := 0;
    R.F2C := F144.dep_00777D80 * 0.5;
    FB4.FCC.FFC := R;
    FB0.F118 := R;
    with F144 do
    begin
      FD0 := R;
      FA0 := R;
    end;
    F11C.F19C := R;
    FB0.FE8 := R;
    FB4.FCC.FCC := R;
  end;
end;
end.
