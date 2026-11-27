unit GB0080A2E8;
{$G+}
interface
uses GC0080A2E8;
type
TF90 = class(TObject)
  procedure dep_0085A714(P: TObject; S: TObject);
end;
TF1A0 = class(TObject)
  Pad: array[0..$90-5] of Byte;
  F90: TF90;
end;
TF64 = class(TObject)
  Pad: array[0..$8C-5] of Byte;
  F8C: set of 0..31;
  Pad2: array[0..$108-$90-1] of Byte;
  F108: set of 0..7;
  function dep_0088F1A0: TF1A0;
end;
TP = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: TF64;
  Pad3: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TX = class(TObject)
  Pad: array[0..$B0-5] of Byte;
  FB0, FB4: Single;
  Pad1: array[0..$C4-$B8-1] of Byte;
  FC4, FC8: Single;
  Pad2: array[0..$E0-$CC-1] of Byte;
  FE0: Single;
  Pad3: array[0..$10C-$E4-1] of Byte;
  F10C: Single;
  Pad4: array[0..$118-$110-1] of Byte;
  F118: Single;
  F11C: Boolean;
  F120: array[0..3] of Single;
  Pad5: array[0..$14C-$130-1] of Byte;
  F14C: Integer;
  procedure v00; virtual; abstract;
  procedure v04; virtual; abstract;
  procedure v08; virtual; abstract;
  procedure v0C; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v1C; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v2C; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v3C; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v48; virtual; abstract;
  function v4C(P: TP): Cardinal; virtual; abstract;
  procedure sub_0080A2E8(P1: TP; P2: Integer; P3: Integer);
end;
implementation
procedure TF90.dep_0085A714(P: TObject; S: TObject); begin end;
function TF64.dep_0088F1A0: TF1A0; begin Result := nil; end;
procedure dep_0088EFE8(O: TF64; A: Byte); begin end;
procedure dep_0088F0E0(O: TF64; A: Byte; B: Boolean); begin end;
procedure dep_004AFC7C(L: Cardinal); stdcall; begin end;
procedure dep_004AFBBC(pname: Cardinal; params: PSingle); stdcall; begin end;
procedure dep_004AFCA4(v: PSingle); stdcall; begin end;
procedure dep_004AFC6C(mode: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE94(x, y, z: Single); stdcall; begin end;
procedure TX.sub_0080A2E8(P1: TP; P2: Integer; P3: Integer);
var
  F: TF64;
  X1, Z1, X2, Z2: Single;
  B5, B2, B20, B0, B8: Boolean;
  Color: array[0..3] of Single;
begin
  if P1.F102 then Exit;
  F := P1.F64;
  if (3 in F.F108) and (F.dep_0088F1A0 <> nil) and (P1.F64.dep_0088F1A0.F90 <> nil) then
    P1.F64.dep_0088F1A0.F90.dep_0085A714(TP(Integer(P1) * 1), Self);
  dep_004AFC7C(v4C(P1));
  Inc(dep_008F61FC, F14C);
  Inc(dep_008F6200);
  if not F11C then Exit;
  X1 := -FB0 * FC4 * 0.5;
  Z1 := -FB4 * FC8 * 0.5;
  X2 := FB0 * FC4 * 0.5;
  Z2 := FB4 * FC8 * 0.5;
  B5 := 5 in P1.F64.F8C;
  B2 := 2 in P1.F64.F8C;
  B20 := 20 in P1.F64.F8C;
  B0 := 0 in P1.F64.F8C;
  B8 := 8 in P1.F64.F8C;
  dep_004AFBBC($B00, @Color);
  dep_0088EFE8(TF64(Integer(P1.F64) * 1), 5);
  dep_0088EFE8(TF64(Integer(P1.F64) * 1), 2);
  dep_0088EFE8(TF64(Integer(P1.F64) * 1), 20);
  dep_0088EFE8(TF64(Integer(P1.F64) * 1), 0);
  dep_0088EFE8(TF64(Integer(P1.F64) * 1), 8);
  dep_004AFCA4(@F120);
  dep_004AFC6C(2);
  dep_004AFE94(X1 - F118, FE0 + F10C, Z1 - F118);
  dep_004AFE94(X1 - F118, FE0 + F10C, Z2 + F118);
  dep_004AFE94(X2 + F118, FE0 + F10C, Z2 + F118);
  dep_004AFE94(X2 + F118, FE0 + F10C, Z1 - F118);
  dep_004AFCD4;
  dep_004AFCA4(@Color);
  dep_0088F0E0(TF64(Integer(P1.F64) * 1), 8, B8);
  dep_0088F0E0(TF64(Integer(P1.F64) * 1), 0, B0);
  dep_0088F0E0(TF64(Integer(P1.F64) * 1), 20, B20);
  dep_0088F0E0(TF64(Integer(P1.F64) * 1), 2, B2);
  dep_0088F0E0(TF64(Integer(P1.F64) * 1), 5, B5);
end;
end.
