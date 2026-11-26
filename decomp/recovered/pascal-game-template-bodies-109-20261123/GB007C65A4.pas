unit GB007C65A4;
interface
type
TV3 = record X, Y, Z: Single; end;
TEv = procedure of object;
TX = class;
TEvO = class(TObject) procedure dep_00811F38; procedure dep_00811F68; procedure dep_008120E8; end;
T194 = class(TObject) Pd: array[0..$194-5] of Byte; F194: Integer; end;
TGg = class(TObject) function dep_00710238: T194; function dep_007101F8: TEvO; end;
TC00836C14 = class(TObject)
  Pd: array[0..$C-5] of Byte;
  FC, F10, F14: AnsiString; F18: Integer; F1C: AnsiString; F20: Integer; F24: Byte; F25: Byte; F26: Byte;
end;
TC00836E34 = class(TObject) Pd: array[0..$C-5] of Byte; FC: Byte; end;
TC00837038 = class(TObject) end;
TC00837198 = class(TObject) end;
TC008375F8 = class(TObject) end;
TC00837834 = class(TObject) end;
TC00837910 = class(TObject) end;
TC00837CB8 = class(TObject) end;
TC00837D60 = class(TObject) end;
TC00837E0C = class(TObject) end;
TC00837F70 = class(TObject) end;
TC0083823C = class(TObject) end;
TC008384D0 = class(TObject) end;
TC00838578 = class(TObject) end;
TC00838630 = class(TObject) end;
TC0083876C = class(TObject) end;
TC0083894C = class(TObject) end;
TC00838A48 = class(TObject) end;
TC00838CBC = class(TObject) end;
TC00838E20 = class(TObject) end;
TC0083751C = class(TObject) end;
THd = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4(P: TObject); virtual;
end;
T10 = class(TObject) Pd: array[0..$10-5] of Byte; F10: TX; end;
THd28 = class(THd) Pd: array[0..$10-5] of Byte; F10: T10; end;
THd4C = class(THd) Pd: array[0..$C-5] of Byte; V: TV3; F18: Boolean; F19: Byte; end;
TH8 = class(TObject)
  Pd: array[0..$8-5] of Byte;
  F8: TC00836C14; FC, F10, F14, F18, F1C, F20, F24: THd; F28: THd28; F2C, F30, F34, F38, F3C, F40, F44, F48: THd; F4C: THd4C;
  F50, F54, F58, F5C: THd;
  function dep_00846764(A: TC00836C14): Boolean;
  function dep_00846754(A: THd): Boolean;
end;
TA4 = class(TObject) function dep_0078F90C(const S: AnsiString): TObject; end;
TA8 = class(TObject)
  F4: TA4; Pd8: Integer; FC: AnsiString;
  function dep_0078E2B0: Integer;
  procedure dep_0078EC24(X: TX);
end;
T44 = class(TObject) Pd: array[0..$1C-5] of Byte; F1C, F20, F24: Single; end;
T7CF = class(TObject) procedure dep_004C9E38(B: Boolean); end;
TX = class(TObject)
  Pd: array[0..$44-5] of Byte; F44: T44;
  Pd1: array[0..$A0-$48-1] of Byte; FA0: Boolean; Pd2: array[0..$A8-$A1-1] of Byte; FA8: TA8;
  Pd3: array[0..$C8-$AC-1] of Byte; FC8: TH8;
  Pd4: array[0..$1A0-$CC-1] of Byte; F1A0: Pointer; Pd5: array[0..$1B0-$1A4-1] of Byte; F1B0: TEv;
  procedure dep_007C7300(O: TObject);
  procedure dep_004CB6C4(B: Byte);
  procedure dep_007C5368(P: TObject);
  procedure dep_007C5444(P: TObject);
  procedure dep_007C5594(P: TObject);
  procedure dep_007C5640(P: TObject);
  procedure dep_007C57C4(P: TObject);
  procedure dep_007C5958(P: TObject);
  procedure dep_007C5C68(P: TObject);
  procedure dep_007C5D70(P: TObject);
  procedure dep_007C5E44(P: TObject);
  procedure dep_007C5EC8(P: TObject);
  procedure dep_007C5F54(P: TObject);
  procedure dep_007C5FE8(P: TObject);
  procedure dep_007C6368(P: TObject);
  procedure dep_007C63F0(P: TObject);
  procedure dep_007C6464(P: TObject);
  function dep_007CFD08: T7CF;
  procedure dep_004C9DF0(B: Boolean);
  procedure sub_007C65A4(P: TObject);
end;
var dep_008FC414: ^TGg; dep_008FC308: ^TV3;
function dep_0040C758(I: Integer): AnsiString;
function dep_004A3858(const A: TV3; const B): Boolean;
implementation
function dep_0040C758(I: Integer): AnsiString; begin end;
function dep_004A3858(const A: TV3; const B): Boolean; begin Result := False; end;
procedure TEvO.dep_00811F38; begin end;
procedure TEvO.dep_00811F68; begin end;
procedure TEvO.dep_008120E8; begin end;
function TGg.dep_00710238: T194; begin Result := nil; end;
function TGg.dep_007101F8: TEvO; begin Result := nil; end;
procedure THd.V0; begin end; procedure THd.V1; begin end; procedure THd.V2; begin end; procedure THd.V3; begin end;
procedure THd.V4(P: TObject); begin end;
function TH8.dep_00846764(A: TC00836C14): Boolean; begin Result := False; end;
function TH8.dep_00846754(A: THd): Boolean; begin Result := False; end;
function TA4.dep_0078F90C(const S: AnsiString): TObject; begin Result := nil; end;
function TA8.dep_0078E2B0: Integer; begin Result := 0; end;
procedure TA8.dep_0078EC24(X: TX); begin end;
procedure T7CF.dep_004C9E38(B: Boolean); begin end;
procedure TX.dep_007C7300(O: TObject); begin end;
procedure TX.dep_004CB6C4(B: Byte); begin end;
procedure TX.dep_007C5368(P: TObject); begin end;
procedure TX.dep_007C5444(P: TObject); begin end;
procedure TX.dep_007C5594(P: TObject); begin end;
procedure TX.dep_007C5640(P: TObject); begin end;
procedure TX.dep_007C57C4(P: TObject); begin end;
procedure TX.dep_007C5958(P: TObject); begin end;
procedure TX.dep_007C5C68(P: TObject); begin end;
procedure TX.dep_007C5D70(P: TObject); begin end;
procedure TX.dep_007C5E44(P: TObject); begin end;
procedure TX.dep_007C5EC8(P: TObject); begin end;
procedure TX.dep_007C5F54(P: TObject); begin end;
procedure TX.dep_007C5FE8(P: TObject); begin end;
procedure TX.dep_007C6368(P: TObject); begin end;
procedure TX.dep_007C63F0(P: TObject); begin end;
procedure TX.dep_007C6464(P: TObject); begin end;
function TX.dep_007CFD08: T7CF; begin Result := nil; end;
procedure TX.dep_004C9DF0(B: Boolean); begin end;
procedure TX.sub_007C65A4(P: TObject);
var L4: TObject;
begin
if P = nil then Exit;
if (P is TC00836C14) and not FC8.dep_00846764(FC8.F8) then begin
 with TC00836C14(P) do
 if Self.FC8.F8 <> TC00836C14(P) then begin
  Self.FC8.F8.F14 := F14;
  Self.FC8.F8.F20 := F20;
  Self.FC8.F8.F24 := F24;
  Self.FC8.F8.F26 := F26;
  Self.FC8.F8.FC := FC;
  L4 := FA8.F4.dep_0078F90C(F1C);
  if L4 = nil then Exit;
  Self.FC8.F8.F10 := F10;
  Self.FC8.F8.F18 := F18;
  Self.FC8.F8.F1C := F1C;
  dep_007C7300(L4);
 end else if FA8 <> nil then begin
  FC8.F8.FC := FC8.F8.F14 + dep_0040C758(FA8.dep_0078E2B0) + '.' + dep_0040C758(dep_008FC414^.dep_00710238.F194);
  FC8.F8.F18 := FA8.dep_0078E2B0;
  FC8.F8.F1C := FA8.FC;
 end;
end
else if (P is TC00836E34) and FC8.dep_00846754(FC8.FC) then begin
 FC8.FC.V4(P);
 dep_004CB6C4(TC00836E34(P).FC);
end
else if (P is TC00837038) and FC8.dep_00846754(FC8.F14) then begin
 FC8.F14.V4(P);
end
else if (P is TC00837198) and FC8.dep_00846754(FC8.F18) then begin
 FC8.F18.V4(P);
 dep_007C5D70(P);
end
else if (P is TC008375F8) and FC8.dep_00846754(FC8.F20) then begin
 FC8.F20.V4(P);
 dep_007C5368(P);
end
else if (P is TC00837834) and FC8.dep_00846754(FC8.F24) then begin
 FC8.F24.V4(P);
 dep_007C5444(P);
end
else if (P is TC00837910) and FC8.dep_00846754(FC8.F28) then begin
 FC8.F28.V4(P);
FC8.F28.F10.F10 := Self;
if FA0 and (FA8 <> nil) and (F1A0 <> nil) then FA8.dep_0078EC24(Self);
end
else if (P is TC00837CB8) and FC8.dep_00846754(FC8.F2C) then begin
 FC8.F2C.V4(P);
 dep_007C5E44(P);
end
else if (P is TC00837D60) and FC8.dep_00846754(FC8.F30) then begin
 FC8.F30.V4(P);
 dep_007C5EC8(P);
end
else if (P is TC00837E0C) and FC8.dep_00846754(FC8.F34) then begin
 FC8.F34.V4(P);
 dep_007C5F54(P);
end
else if (P is TC00837F70) and FC8.dep_00846754(FC8.F38) then begin
 FC8.F38.V4(P);
 dep_007C5FE8(P);
end
else if (P is TC0083823C) and FC8.dep_00846754(FC8.F3C) then begin
 FC8.F3C.V4(P);
 dep_007C6368(P);
end
else if (P is TC008384D0) and FC8.dep_00846754(FC8.F40) then begin
 FC8.F40.V4(P);
 dep_007C5594(P);
end
else if (P is TC00838578) and FC8.dep_00846754(FC8.F44) then begin
 FC8.F44.V4(P);
 dep_007C5640(P);
end
else if (P is TC00838630) and FC8.dep_00846754(FC8.F48) then begin
 FC8.F48.V4(P);
 dep_007C57C4(P);
end
else if (P is TC0083876C) and FC8.dep_00846754(FC8.F4C) then begin
 FC8.F4C.V4(P);
if FC8.F4C.F18 then begin
 if FA0 then
  case FC8.F4C.F19 of
   0: F1B0 := dep_008FC414^.dep_007101F8.dep_00811F38;
   1: F1B0 := dep_008FC414^.dep_007101F8.dep_00811F68;
   2: F1B0 := dep_008FC414^.dep_007101F8.dep_008120E8;
   3: F1B0 := nil;
  end
 else begin
  F1B0 := nil;
  F44.F1C := F44.F1C + FC8.F4C.V.X;
  F44.F20 := F44.F20 + FC8.F4C.V.Y;
  F44.F24 := F44.F24 + FC8.F4C.V.Z;
  if not dep_004A3858(FC8.F4C.V, dep_008FC308^) then begin
   dep_007CFD08.dep_004C9E38(False);
   dep_004C9DF0(False);
  end;
 end;
end else F1B0 := nil;
end
else if (P is TC0083894C) and FC8.dep_00846754(FC8.F50) then begin
 FC8.F50.V4(P);
 dep_007C5958(P);
end
else if (P is TC00838A48) and FC8.dep_00846754(FC8.F54) then begin
 FC8.F54.V4(P);
 dep_007C63F0(P);
end
else if (P is TC00838CBC) and FC8.dep_00846754(FC8.F58) then begin
 FC8.F58.V4(P);
 dep_007C5C68(P);
end
else if (P is TC00838E20) and FC8.dep_00846754(FC8.F5C) then begin
 FC8.F5C.V4(P);
end
else if (P is TC0083751C) and FC8.dep_00846754(FC8.F1C) then begin
 FC8.F1C.V4(P);
 dep_007C6464(P);
end;
end;
end.
