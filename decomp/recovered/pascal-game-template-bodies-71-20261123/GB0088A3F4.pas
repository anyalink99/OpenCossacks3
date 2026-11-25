//sym TV0088A3F4.sub_0088A3F4
//extra u/gc88a3f4.pas
unit GB0088A3F4;
{$G+}
interface
uses GC0088A3F4;
type
TE = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TVec;
  F20: TVec;
  F2C: Single;
  F30, F34: Single;
  F38: Single;
end;
TL = class(TObject)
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
  function V19: TE; virtual;
end;
TM = class(TObject)
  function dep_004CA538(const V: TVec): TVec;
end;
TW18 = class(TObject)
  function dep_00890D28: TVec;
end;
TV0088A3F4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TL;
  F14: Single;
  F18: TW18;
  Pad1: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  Pad2: Integer;
  F30: Byte;
  Pad3: Byte;
  F32: Byte;
  Pad4: array[0..12] of Byte;
  F40: Single;
  function dep_004CC5C8: TM;
  function dep_0088A394: TVec;
  procedure sub_0088A3F4(N: Integer; A, B: Single);
end;
procedure dep_00888BDC(B: Byte; var V: TVec; const R; X: Integer);
function dep_004A2504(const A, B: TVec): TVec;
procedure dep_004A35D4(var V: TVec; S: Single);
procedure dep_004A2370(const A, B: TVec; var R: TVec);
function dep_004A368C(const A: TVec; S: Single): TVec;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
function TL.V19: TE; begin Result := nil; end;
function TM.dep_004CA538(const V: TVec): TVec; begin Result.X := 0; end;
function TW18.dep_00890D28: TVec; begin Result.X := 0; end;
function TV0088A3F4.dep_004CC5C8: TM; begin Result := nil; end;
function TV0088A3F4.dep_0088A394: TVec; begin Result.X := 0; end;
procedure dep_00888BDC(B: Byte; var V: TVec; const R; X: Integer); begin end;
function dep_004A2504(const A, B: TVec): TVec; begin Result.X := 0; end;
procedure dep_004A35D4(var V: TVec; S: Single); begin end;
procedure dep_004A2370(const A, B: TVec; var R: TVec); begin end;
function dep_004A368C(const A: TVec; S: Single): TVec; begin Result.X := 0; end;
procedure TV0088A3F4.sub_0088A3F4(N: Integer; A, B: Single);
var V, W, M: TVec; E: TE;
begin
  if F10 <> nil then begin
    M := dep_004CC5C8.dep_004CA538(dep_008F4A98);
    W := dep_0088A394;
    while N > 0 do begin
      E := F10.V19;
      E.F38 := F14;
      dep_00888BDC(F32, V, F28, F20);
      if F30 = 1 then V := dep_004A2504(dep_004CC5C8.dep_004CA538(V), M);
      dep_004A35D4(V, F14);
      dep_004A2370(W, V, E.F14);
      dep_00888BDC(F32, V, F24, 0);
      dep_004A2370(F18.dep_00890D28, V, E.F20);
      E.F20 := dep_004A368C(E.F20, F14);
      if F30 = 1 then E.F20 := dep_004A2504(dep_004CC5C8.dep_004CA538(E.F20), M);
      E.F30 := B;
      E.F34 := A;
      if F40 <> 0 then E.F2C := Random * F40 else E.F2C := 0;
      Dec(N);
    end;
  end;
end;
end.
