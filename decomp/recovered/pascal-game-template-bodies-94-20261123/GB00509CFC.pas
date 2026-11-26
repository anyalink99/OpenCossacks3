unit GB00509CFC;
interface
type
TG = class(TObject)
  procedure dep_0088F970;
end;
TP = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Pointer;
  F50: Pointer;
  Pad1: array[0..$64-$54-1] of Byte;
  F64: TG;
  Pad2: array[0..$102-$68-1] of Byte;
  F102: Boolean;
  F103: Boolean;
  F104: Boolean;
end;
TA = class(TObject)
  procedure dep_004EF810(P: TP);
  function dep_004EFAFC(P: TP): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: set of 0..7;
  Pad1: array[0..$A0-$3D-1] of Byte;
  FA0: TA;
  Pad2: array[0..3] of Byte;
  FA8: Byte;
  Pad3: array[0..2] of Byte;
  FAC: Pointer;
  FB0: Pointer;
  Pad4: array[0..$C4-$B4-1] of Byte;
  FC4: Boolean;
  Pad5: array[0..$CC-$C5-1] of Byte;
  FCC: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  function V19(P: TP): Integer; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36(P: TP); virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39(A, B: Integer; P: TP); virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46(P: TP); virtual;
  procedure dep_00509C14;
  function dep_004C998C: Boolean;
  function dep_004C9D90: Integer;
  procedure sub_00509CFC(P: TP; B: Boolean; C: Boolean);
end;
procedure dep_004BE9E8;
procedure dep_004BE9F0;
procedure dep_004AFC7C(L: Integer); stdcall;
implementation
procedure TG.dep_0088F970; begin end;
procedure TA.dep_004EF810(P: TP); begin end;
function TA.dep_004EFAFC(P: TP): Boolean; begin Result := False; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V20; begin end;
procedure TX.V21; begin end;
procedure TX.V22; begin end;
procedure TX.V23; begin end;
procedure TX.V24; begin end;
procedure TX.V25; begin end;
procedure TX.V26; begin end;
procedure TX.V27; begin end;
procedure TX.V28; begin end;
procedure TX.V29; begin end;
procedure TX.V30; begin end;
procedure TX.V31; begin end;
procedure TX.V32; begin end;
procedure TX.V33; begin end;
procedure TX.V34; begin end;
procedure TX.V35; begin end;
procedure TX.V37; begin end;
procedure TX.V38; begin end;
procedure TX.V40; begin end;
procedure TX.V41; begin end;
procedure TX.V42; begin end;
procedure TX.V43; begin end;
procedure TX.V44; begin end;
procedure TX.V45; begin end;
function TX.V19(P: TP): Integer; begin Result := 0; end;
procedure TX.V36(P: TP); begin end;
procedure TX.V39(A, B: Integer; P: TP); begin end;
procedure TX.V46(P: TP); begin end;
procedure TX.dep_00509C14; begin end;
function TX.dep_004C998C: Boolean; begin Result := False; end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
procedure dep_004BE9E8; begin end;
procedure dep_004BE9F0; begin end;
procedure dep_004AFC7C(L: Integer); stdcall; begin end;
procedure TX.sub_00509CFC(P: TP; B: Boolean; C: Boolean);
begin
  P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P;
  if FB0 <> nil then dep_004BE9E8;
  if B then begin
    case FA8 of
      2: ;
      1: P.F64.dep_0088F970;
    end;
    if not P.F102 then begin
      if FC4 and (FAC <> nil) then begin
        P.F4C := FAC;
        if not FCC then dep_00509C14;
      end else
        P.F4C := nil;
      if FB0 <> nil then P.F50 := FB0 else P.F50 := nil;
      if P.F104 or not (dep_004C998C or (0 in F3C)) then V46(P);
      FA0.dep_004EF810(P);
      repeat
        if (0 in F3C) or P.F104 then V36(P)
        else dep_004AFC7C(V19(P));
      until not FA0.dep_004EFAFC(P);
      P.F4C := nil;
    end else begin
      if (0 in F3C) or P.F104 then V36(P)
      else dep_004AFC7C(V19(P));
    end;
    if FA8 <> 0 then P.F64.dep_0088F970;
  end;
  if FB0 <> nil then dep_004BE9F0;
  if C and (dep_004C9D90 > 0) then V39(0, dep_004C9D90 - 1, P);
end;
end.
