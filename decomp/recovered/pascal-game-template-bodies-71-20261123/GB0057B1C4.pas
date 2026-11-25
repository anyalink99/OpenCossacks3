unit GB0057B1C4;
{$G+}
interface
uses GC0057B1C4;
type
TW1 = class(TObject)
  procedure dep_004D1310(A, B: Integer);
end;
TW2 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual;
  procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual;
  procedure V32; virtual;
  procedure V33(A, B, C, D: Integer); virtual;
  procedure dep_00479174;
  function dep_00492324: Integer;
end;
TV0057B1C4 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW1;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..31] of Byte;
  F5C: TW2;
  Pad2: array[0..3] of Byte;
  F64: Byte;
  F65: Boolean;
  F66: Boolean;
  Pad3: array[0..124] of Byte;
  FE4: Integer;
  Pad4: array[0..15] of Byte;
  FF8: Integer;
  procedure dep_0057B150;
  procedure dep_0057B154;
  procedure dep_004D2BC4(W: Integer);
  procedure dep_004D2BE8(W: Integer);
  procedure sub_0057B1C4(Mode: Integer);
end;
var dep_008F7070: array[0..255] of Integer;
function dep_008915A8: Integer;
procedure dep_0057A890(A, B: Integer);
function dep_00408E5C(H, C: Integer): Integer; stdcall;
implementation
procedure TW1.dep_004D1310(A, B: Integer); begin end;
procedure TW2.V0; begin end; procedure TW2.V1; begin end; procedure TW2.V2; begin end; procedure TW2.V3; begin end;
procedure TW2.V4; begin end; procedure TW2.V5; begin end; procedure TW2.V6; begin end; procedure TW2.V7; begin end;
procedure TW2.V8; begin end; procedure TW2.V9; begin end; procedure TW2.V10; begin end; procedure TW2.V11; begin end;
procedure TW2.V12; begin end; procedure TW2.V13; begin end; procedure TW2.V14; begin end; procedure TW2.V15; begin end;
procedure TW2.V16; begin end; procedure TW2.V17; begin end; procedure TW2.V18; begin end; procedure TW2.V19; begin end;
procedure TW2.V20; begin end; procedure TW2.V21; begin end; procedure TW2.V22; begin end; procedure TW2.V23; begin end;
procedure TW2.V24; begin end; procedure TW2.V25; begin end; procedure TW2.V26; begin end; procedure TW2.V27; begin end;
procedure TW2.V28; begin end; procedure TW2.V29; begin end; procedure TW2.V30; begin end; procedure TW2.V31; begin end;
procedure TW2.V32; begin end;
procedure TW2.V33(A, B, C, D: Integer); begin end;
procedure TW2.dep_00479174; begin end;
function TW2.dep_00492324: Integer; begin Result := 0; end;
procedure TV0057B1C4.dep_0057B150; begin end;
procedure TV0057B1C4.dep_0057B154; begin end;
procedure TV0057B1C4.dep_004D2BC4(W: Integer); begin end;
procedure TV0057B1C4.dep_004D2BE8(W: Integer); begin end;
function dep_008915A8: Integer; begin Result := 0; end;
procedure dep_0057A890(A, B: Integer); begin end;
function dep_00408E5C(H, C: Integer): Integer; stdcall; begin Result := 0; end;
procedure TV0057B1C4.sub_0057B1C4(Mode: Integer);
begin
  FF8 := Mode;
  if F65 and (F5C <> nil) then begin
    dep_0057B150;
    if (dep_00900038.dep_0047A1D0 <> dep_00903874^[Mode].W0) or
       (dep_00900038.dep_0047A1C4 <> dep_00903874^[Mode].W2) or
       (dep_008915A8 <> dep_008F7070[F64]) then begin
      dep_0057A890(Mode, FE4);
      F66 := True;
    end;
    dep_004D2BC4(dep_00903874^[Mode].W0);
    dep_004D2BE8(dep_00903874^[Mode].W2);
    FE4 := dep_00903874^[Mode].B5;
    F5C.V33(0, 0, F34, F38);
    F5C.dep_00479174;
    dep_00408E5C(F5C.dep_00492324, 3);
    F30.dep_004D1310(F34, F38);
    dep_0057B154;
  end;
end;
end.
