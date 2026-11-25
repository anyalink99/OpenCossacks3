unit GB00709000;
interface
type
TS8 = set of 0..7;
TT = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
end;
TE = class(TObject)
  F4: Pointer;
  Pad0: array[0..$11-8-1] of Byte;
  F11: TS8;
  Pad1: array[0..$18-$12-1] of Byte;
  F18: TT;
  Pad2: array[0..$2D-$1C-1] of Byte;
  F2D: Boolean;
end;
TC94 = class(TObject)
  procedure dep_0051D464;
  function dep_005200F0: Integer;
  function dep_005200C8(I: Integer): TE;
  function dep_0052012C: Integer;
  function dep_00520104(I: Integer): TE;
  function dep_0051F980: Integer;
  function dep_0051F958(I: Integer): TE;
  function dep_005200B4: Integer;
  function dep_0052008C(I: Integer): TE;
end;
TFC8 = class(TObject)
  function dep_007620C4: AnsiString;
  procedure dep_007620EC(const S: AnsiString);
end;
T118 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TFC8;
end;
T7101 = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: T118;
end;
T7100 = class(TObject)
  procedure dep_00573420;
end;
T60 = class(TObject)
  procedure dep_00790E90;
  procedure dep_00790EF0;
  procedure dep_00790EC0;
end;
T34 = class(TObject)
  procedure dep_00768E58;
end;
T7102 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
end;
TC4C = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: T60;
  function dep_007101F0: T7101;
  function dep_00710068: T7100;
  function dep_00710260: T7102;
end;
TSL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TS = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TSL;
  F48: Boolean;
  F49: Boolean;
  Pad1: array[0..1] of Byte;
  F4C: TC4C;
  Pad2: array[0..$90-$50-1] of Byte;
  F90: AnsiString;
  F94: TC94;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual;
  procedure V11(E: TE); virtual;
  procedure dep_00709460(A: Boolean);
  function dep_00706508(A, B: Boolean): Pointer;
  function dep_0070653C(const S: AnsiString; P: Pointer): TC94;
  function dep_0070ABB4(P: Pointer): Boolean;
  procedure dep_005203D0(E: TE);
  function dep_005200BC(E: TE): Integer;
  procedure dep_005203DC(E: TE);
  function dep_005200F8(E: TE): Integer;
  function dep_00519418(E: TE): Integer;
  procedure dep_005203B8(E: TE);
  function dep_00520080(E: TE): Integer;
  function dep_0051944C: Integer;
  function dep_00519424(I: Integer): TE;
  procedure dep_0070A28C(T: TT);
  procedure dep_00709C28;
  procedure dep_0070DB4C;
  procedure sub_00709000(A, B, C, D: Boolean);
end;
function dep_00703C74: AnsiString;
procedure dep_00703C90(const S: AnsiString);
function dep_0040C138(const S: AnsiString): AnsiString;
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TC94.dep_0051D464; begin end;
function TC94.dep_005200F0: Integer; begin Result := 0; end;
function TC94.dep_005200C8(I: Integer): TE; begin Result := nil; end;
function TC94.dep_0052012C: Integer; begin Result := 0; end;
function TC94.dep_00520104(I: Integer): TE; begin Result := nil; end;
function TC94.dep_0051F980: Integer; begin Result := 0; end;
function TC94.dep_0051F958(I: Integer): TE; begin Result := nil; end;
function TC94.dep_005200B4: Integer; begin Result := 0; end;
function TC94.dep_0052008C(I: Integer): TE; begin Result := nil; end;
function TFC8.dep_007620C4: AnsiString; begin end;
procedure TFC8.dep_007620EC(const S: AnsiString); begin end;
procedure T7100.dep_00573420; begin end;
procedure T60.dep_00790E90; begin end;
procedure T60.dep_00790EF0; begin end;
procedure T60.dep_00790EC0; begin end;
procedure T34.dep_00768E58; begin end;
function TC4C.dep_007101F0: T7101; begin Result := nil; end;
function TC4C.dep_00710068: T7100; begin Result := nil; end;
function TC4C.dep_00710260: T7102; begin Result := nil; end;
procedure TSL.V0; begin end; procedure TSL.V1; begin end; procedure TSL.V2; begin end;
function TSL.V3(I: Integer): AnsiString; begin end;
procedure TSL.V4; begin end;
function TSL.V5: Integer; begin Result := 0; end;
procedure TS.V0; begin end; procedure TS.V1; begin end; procedure TS.V2; begin end; procedure TS.V3; begin end;
procedure TS.V4; begin end; procedure TS.V5; begin end; procedure TS.V6; begin end; procedure TS.V7; begin end;
procedure TS.V8; begin end; procedure TS.V9; begin end; procedure TS.V10; begin end;
procedure TS.V11(E: TE); begin end;
procedure TS.dep_00709460(A: Boolean); begin end;
function TS.dep_00706508(A, B: Boolean): Pointer; begin Result := nil; end;
function TS.dep_0070653C(const S: AnsiString; P: Pointer): TC94; begin Result := nil; end;
function TS.dep_0070ABB4(P: Pointer): Boolean; begin Result := False; end;
procedure TS.dep_005203D0(E: TE); begin end;
function TS.dep_005200BC(E: TE): Integer; begin Result := 0; end;
procedure TS.dep_005203DC(E: TE); begin end;
function TS.dep_005200F8(E: TE): Integer; begin Result := 0; end;
function TS.dep_00519418(E: TE): Integer; begin Result := 0; end;
procedure TS.dep_005203B8(E: TE); begin end;
function TS.dep_00520080(E: TE): Integer; begin Result := 0; end;
function TS.dep_0051944C: Integer; begin Result := 0; end;
function TS.dep_00519424(I: Integer): TE; begin Result := nil; end;
procedure TS.dep_0070A28C(T: TT); begin end;
procedure TS.dep_00709C28; begin end;
procedure TS.dep_0070DB4C; begin end;
function dep_00703C74: AnsiString; begin end;
procedure dep_00703C90(const S: AnsiString); begin end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TS.sub_00709000(A, B, C, D: Boolean);
var I: Integer; S1, S10: AnsiString; E1, E2, E3, E4: TE;
begin
  if F4C <> nil then begin
    if (F4C.dep_007101F0 <> nil) and (F4C.dep_007101F0.F118 <> nil) then
      S1 := F4C.dep_007101F0.F118.FC8.dep_007620C4
    else S1 := '';
    if F4C.dep_00710068 <> nil then F4C.dep_00710068.dep_00573420;
    if F4C.F60 <> nil then begin
      F4C.F60.dep_00790E90;
      F4C.F60.dep_00790EF0;
    end;
  end else S1 := '';
  S10 := dep_00703C74;
  dep_00709460(A);
  if Length(dep_0040C138(F90)) > 0 then begin
    if not A then F49 := True;
    F94 := dep_0070653C(F90, dep_00706508(C, D));
    F49 := False;
    {$B+}
    if B and A then F94.dep_0051D464;
    {$B-}
  end;
  if F94 <> nil then begin
    if F48 then
      for I := 0 to F44.V5 - 1 do
        dep_008CECB0('CompileFramework() - compile global script error: ' + F44.V3(I));
    for I := 0 to F94.dep_005200F0 - 1 do begin
      E1 := F94.dep_005200C8(I);
      if not (1 in E1.F11) and not dep_0070ABB4(E1.F4) then
        if A then dep_005203D0(E1)
        else if dep_005200BC(E1) = -1 then dep_005203D0(E1);
    end;
    for I := 0 to F94.dep_0052012C - 1 do begin
      E2 := F94.dep_00520104(I);
      if E2.F2D and not dep_0070ABB4(E2.F4) then
        if A then dep_005203DC(E2)
        else if dep_005200F8(E2) = -1 then dep_005203DC(E2);
    end;
    for I := 0 to F94.dep_0051F980 - 1 do begin
      E3 := F94.dep_0051F958(I);
      if not (1 in E3.F11) and not dep_0070ABB4(E3.F4) then
        if A then V11(E3)
        else if dep_00519418(E3) = -1 then V11(E3);
    end;
    for I := 0 to F94.dep_005200B4 - 1 do begin
      E4 := F94.dep_0052008C(I);
      if not dep_0070ABB4(E4.F4) then
        if A then dep_005203B8(E4)
        else if dep_00520080(E4) = -1 then dep_005203B8(E4);
    end;
    for I := 0 to dep_0051944C - 1 do begin
      E4 := dep_00519424(I);
      if E4.F18.F2C = 6 then dep_0070A28C(E4.F18);
    end;
    if not F48 then begin
      dep_00709C28;
      dep_0070DB4C;
      if (F4C <> nil) and (F4C.dep_00710260 <> nil) then F4C.dep_00710260.F34.dep_00768E58;
      if (F4C <> nil) and (F4C.dep_007101F0 <> nil) and (F4C.dep_007101F0.F118 <> nil) and (S1 <> '') then
        F4C.dep_007101F0.F118.FC8.dep_007620EC(S1);
      if (F4C <> nil) and (F4C.F60 <> nil) then F4C.F60.dep_00790EC0;
      if S10 <> '' then dep_00703C90(S10);
    end;
  end;
end;
end.
