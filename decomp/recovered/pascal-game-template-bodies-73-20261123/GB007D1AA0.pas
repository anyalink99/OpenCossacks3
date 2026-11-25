unit GB007D1AA0;
{$G+}
interface
uses GC007D1AA0;
type
TVec3 = record X, Y, Z: Single; end;
TA4 = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: Single;
end;
TF44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TFD4 = class(TObject)
  procedure dep_0086EDE0(A, B: Single);
  procedure dep_0086FD30(K: Integer);
end;
T8 = class;
TAC = class(TObject)
  procedure dep_007BFD38(O: T8; B: Boolean);
end;
T8 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TF44;
  Pad1: array[0..$A4-$48-1] of Byte;
  FA4: TA4;
  Pad2: array[0..$AC-$A8-1] of Byte;
  FAC: TAC;
  Pad3: array[0..$D4-$B0-1] of Byte;
  FD4: TFD4;
  Pad4: array[0..$148-$D8-1] of Byte;
  F148: Double;
end;
T160 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec3;
end;
T15C = class(TObject)
  procedure dep_0074B78C(O: T8);
end;
TEC = class(TObject)
  function dep_008728E4(O: T8): Integer;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: T8;
  Pad1: array[0..$48-$C-1] of Byte;
  F48: Boolean;
  Pad2: array[0..2] of Byte;
  F4C: AnsiString;
  F50: AnsiString;
  Pad3: array[0..$7C-$54-1] of Byte;
  F7C: Boolean;
  Pad4: array[0..$E4-$7D-1] of Byte;
  FE4: Single;
  Pad5: array[0..$EC-$E8-1] of Byte;
  FEC: TEC;
  FF0: Integer;
  Pad6: array[0..$FC-$F4-1] of Byte;
  FFC: Byte;
  FFD: Byte;
  FFE: Byte;
  Pad7: array[0..0] of Byte;
  F100: Integer;
  F104: Integer;
  F108: Boolean;
  Pad8: array[0..$115-$109-1] of Byte;
  F115: Boolean;
  Pad9: array[0..$12C-$116-1] of Byte;
  F12C: Integer;
  Pad10: array[0..$14C-$130-1] of Byte;
  F14C: AnsiString;
  F150: AnsiString;
  Pad11: array[0..$15C-$154-1] of Byte;
  F15C: T15C;
  F160: T160;
  procedure dep_007D2144(E: TEC);
  procedure dep_007D1F6C(const S: AnsiString);
  procedure dep_007D223C;
  procedure dep_007D2788(B: Boolean);
  procedure dep_007D5C00;
  procedure sub_007D1AA0(B: Boolean);
end;
{$A8}
function dep_005103E0(const A, B: TVec3): Single;
implementation
function TF44.dep_00890D28: TVec3; begin end;
procedure TFD4.dep_0086EDE0(A, B: Single); begin end;
procedure TFD4.dep_0086FD30(K: Integer); begin end;
procedure TAC.dep_007BFD38(O: T8; B: Boolean); begin end;
procedure T15C.dep_0074B78C(O: T8); begin end;
function TEC.dep_008728E4(O: T8): Integer; begin Result := 0; end;
procedure TX.dep_007D2144(E: TEC); begin end;
procedure TX.dep_007D1F6C(const S: AnsiString); begin end;
procedure TX.dep_007D223C; begin end;
procedure TX.dep_007D2788(B: Boolean); begin end;
procedure TX.dep_007D5C00; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
procedure TX.sub_007D1AA0(B: Boolean);
var V: TVec3; T: Single; K: Integer; P: T160;
begin
  if B <> F48 then begin
    F108 := True;
    F8.FA4.FF8 := 1;
    if F8.FAC <> nil then F8.FAC.dep_007BFD38(F8, B);
    F48 := B;
    if F8.FAC <> nil then dep_008FA508.F6C.dep_00733230(F8);
    T := dep_008FA508.FE0 - F8.F148;
    if not F48 then begin
      P := F160;
      if P <> nil then begin
        V := F8.F44.dep_00890D28;
        if 0.2 > dep_005103E0(P.F10, V) then begin
          F15C := T15C(F160);
          F15C.dep_0074B78C(F8);
        end;
      end;
      F8.FD4.dep_0086EDE0(0, 0);
      if (FEC <> nil) and (FFD = 1) and (FFE = FFC) and (FFC in [1..5]) then
        K := FEC.dep_008728E4(F8)
      else
        K := -1;
      FF0 := 0;
      F104 := 0;
      F100 := 0;
      FFE := 0;
      FFC := 0;
      FFD := 0;
      F115 := False;
      dep_007D2144(FEC);
      if F12C >= 0 then F50 := F150;
      if (F50 <> '') and not F7C then dep_007D1F6C(F50);
      if K >= 0 then F8.FD4.dep_0086FD30(K);
    end else begin
      if F15C <> nil then begin
        F15C.dep_0074B78C(nil);
        F15C := nil;
      end;
      dep_007D223C;
      FF0 := 0;
      F104 := 0;
      F100 := 0;
      FFE := 0;
      FFC := 0;
      FFD := 0;
      F115 := False;
      FE4 := -T;
      dep_007D2788(False);
      if F12C >= 0 then F4C := F14C;
      if F4C <> '' then dep_007D1F6C(F4C);
      dep_007D2144(FEC);
      dep_007D5C00;
    end;
  end;
end;
end.
