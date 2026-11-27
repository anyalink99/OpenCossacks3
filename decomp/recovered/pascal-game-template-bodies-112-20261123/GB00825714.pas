unit GB00825714;
interface
{$G+}
uses GC00825714;
type
TVec3 = record X, Y, Z: Single; end;
TA3 = array[0..2] of Single;
TBox = record A: array[0..2] of Integer; end;
TV2 = record X, Y, Z, W: Single; end;
TR16 = record A, B, C, D: Single; end;
TCell = class;
TCells = array[0..1000000] of TCell; PCells = ^TCells;
TRows = array[0..1000000] of PCells; PRows = ^TRows;
TCtx = packed record Pad0: array[0..$60-1] of Byte; F60: Byte; F61: Byte; F62: Byte; Pad1: array[0..$7D-1] of Byte; FE0: TVec3; Pad2: array[0..$16-1] of Byte; F102: Boolean;  end;
TCell = class(TObject) Pad0: array[0..$8-1] of Byte; FC: Integer; Pad1: array[0..$18-1] of Byte; F28: Boolean; F29: Boolean; Pad2: array[0..$A-1] of Byte; F34: Integer; function dep_008206C0: Single; function dep_0082075C: Single; function dep_008207F8: TV2; function dep_008208A4: TR16;
 procedure dep_00820F74(var C: TCtx); procedure dep_00820D38(var C: TCtx); procedure dep_00820E9C(var C: TCtx); end;
TEv = procedure(var C: TCtx; O: TObject) of object;
T1C4 = class(TObject) F4: Pointer; Pad0: array[0..$20-1] of Byte; FOn: TEv;  end;
T58 = class(TObject)  procedure dep_0081EAA8(var C: TCtx; var A, B: Byte; var D: Integer; var E, F: Byte); procedure dep_0081EBA4(var C: TCtx; A, B: Byte; D: Integer; E, F: Byte); end;
TX = class(TObject) Pad0: array[0..$54-1] of Byte; F58: T58; Pad1: array[0..$8-1] of Byte; F64: Byte; Pad2: array[0..$3F-1] of Byte; FA4: Integer; FA8: Integer; Pad3: array[0..$8-1] of Byte; FB4: Single; FB8: Single; FBC: PRows; Pad4: array[0..$8-1] of Byte; FC8: Integer; FCC: Integer; FD0: Integer; FD4: Integer; FD8: Integer; FDC: Integer; FE0: Integer; FE4: Integer; FE8: TBox; FF4: TVec3; F100: TVec3; F10C: TVec3; F118: TVec3; F124: TVec3; F130: TVec3; F13C: TVec3; Pad5: array[0..$1-1] of Byte; F149: Byte; Pad6: array[0..$3-1] of Byte; F14D: Byte; F14E: Byte; Pad7: array[0..$1-1] of Byte; F150: Integer; Pad8: array[0..$C-1] of Byte; F160: Byte; Pad9: array[0..$63-1] of Byte; F1C4: T1C4; F1C8: Pointer; F1CC: Pointer; F1D0: Pointer; function dep_00822048(V: Single): Integer; function dep_008220C4(V: Single): Integer;
 procedure dep_00825418(var C: TCtx); procedure dep_008263A0(var C: TCtx; B: Boolean); procedure dep_00826FA0(var C: TCtx); procedure dep_008272E0(var C: TCtx; B: Boolean);
 procedure dep_00827688(var C: TCtx); procedure dep_00825FE0(var C: TCtx); procedure dep_00826288(var C: TCtx; A, B: Pointer; D: Integer); procedure dep_00826F88(var C: TCtx; A: Pointer); procedure dep_00826AD8(var C: TCtx);
 procedure sub_00825714(var C: TCtx); end;
procedure dep_00828E3C(const B: TBox; var A1, A2: TA3);
function dep_004A6BEC(A, B: Single): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A582C(const A, B: TVec3): Single;
function dep_00828FC0(const A, B, C, D: TVec3; X, Z: Single): Boolean;
function dep_00829120(const A: TVec3; var L: Byte; P, Q, R, S: Single): Boolean;
procedure dep_0089E0F0(P: Pointer; B: Integer);
implementation
procedure dep_00828E3C(const B: TBox; var A1, A2: TA3); begin end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A582C(const A, B: TVec3): Single; begin Result := 0; end;
function dep_00828FC0(const A, B, C, D: TVec3; X, Z: Single): Boolean; begin Result := False; end;
function dep_00829120(const A: TVec3; var L: Byte; P, Q, R, S: Single): Boolean; begin Result := False; end;
procedure dep_0089E0F0(P: Pointer; B: Integer); begin end;
function TCell.dep_008206C0: Single; begin Result := 0; end;
function TCell.dep_0082075C: Single; begin Result := 0; end;
function TCell.dep_008207F8: TV2; begin end;
function TCell.dep_008208A4: TR16; begin end;
procedure TCell.dep_00820F74(var C: TCtx); begin end;
procedure TCell.dep_00820D38(var C: TCtx); begin end;
procedure TCell.dep_00820E9C(var C: TCtx); begin end;
procedure T58.dep_0081EAA8(var C: TCtx; var A, B: Byte; var D: Integer; var E, F: Byte); begin end;
procedure T58.dep_0081EBA4(var C: TCtx; A, B: Byte; D: Integer; E, F: Byte); begin end;
function TX.dep_00822048(V: Single): Integer; begin Result := 0; end;
function TX.dep_008220C4(V: Single): Integer; begin Result := 0; end;
procedure TX.dep_00825418(var C: TCtx); begin end;
procedure TX.dep_008263A0(var C: TCtx; B: Boolean); begin end;
procedure TX.dep_00826FA0(var C: TCtx); begin end;
procedure TX.dep_008272E0(var C: TCtx; B: Boolean); begin end;
procedure TX.dep_00827688(var C: TCtx); begin end;
procedure TX.dep_00825FE0(var C: TCtx); begin end;
procedure TX.dep_00826288(var C: TCtx; A, B: Pointer; D: Integer); begin end;
procedure TX.dep_00826F88(var C: TCtx; A: Pointer); begin end;
procedure TX.dep_00826AD8(var C: TCtx); begin end;
procedure TX.sub_00825714(var C: TCtx);
var
  Saved: Integer;
  S61, S62, S60: Byte;
  Radius: Single;
  L10, X11, X12: Byte;
  X14: Integer;
  X18, X19: Byte;
  A1, A2: TA3;
  R: TR16;
  A3, A4: TA3;
  V64, V70, N: TVec3;
  I, J: Integer;
  Cell: TCell;
  Edge: Boolean;
begin
  if (FBC = nil) or (F160 <> 0) or C.F102 then Exit;
  F1C4 := nil;
  F1C8 := nil;
  F1CC := nil;
  F1D0 := nil;
  dep_00828E3C(FE8, A1, A2);
  FC8 := dep_00822048(A1[F14D]);
  FCC := dep_008220C4(A1[F14E]);
  FD0 := dep_00822048(A2[F14D]);
  FD4 := dep_008220C4(A2[F14E]);
  S62 := C.F62;
  if F149 = 0 then C.F62 := 1 else C.F62 := 2;
  S61 := C.F61;
  C.F61 := 1;
  Inc(F150);
  S60 := C.F60;
  C.F60 := 2;
  dep_00828E3C(TBox(F118), A3, A4);
  FD8 := dep_00822048(A3[F14D]);
  FDC := dep_008220C4(A3[F14E]);
  FE0 := dep_00822048(A4[F14D]);
  FE4 := dep_008220C4(A4[F14E]);
  Radius := Sqrt(Sqr(dep_004A6BEC(FB4, FB8)) * 0.5);
  N := dep_004A2A60(dep_004A2504(F100, FF4), dep_004A2504(F10C, FF4));
  if F64 = 0 then
  begin
    for J := FDC to FE4 do
      for I := FD8 to FE0 do
      begin
        Cell := FBC[I][J];
        if (Cell.FC > 0) and (Cell.F34 <> F150) then
        begin
          Cell.F29 := False;
          Cell.F34 := F150;
          V70.X := Cell.dep_008206C0;
          V70.Y := 0;
          V70.Z := Cell.dep_0082075C;
          V64.X := Cell.dep_008207F8.X;
          V64.Y := 0;
          V64.Z := Cell.dep_008207F8.Y;
          if (I < FC8) or (I > FD0) or (J < FCC) or (J > FD4) or (dep_004A582C(C.FE0, V70) <= Radius) then
            if dep_004A2A60(dep_004A2504(F100, V64), dep_004A2504(F10C, V64)).Y * N.Y > 0 then
              if dep_00828FC0(F118, F124, F130, F13C, V70.X, V70.Z) then
              begin
                Cell.F29 := True;
                Cell.F28 := True;
                Cell.dep_00820F74(C);
              end;
        end;
      end;
  end
  else
  begin
    for J := FDC to FE4 do
      for I := FD8 to FE0 do
      begin
        Cell := FBC[I][J];
        if (Cell.FC > 0) and (Cell.F34 <> F150) then
        begin
          Cell.F29 := False;
          Cell.F34 := F150;
          Edge := (I = 0) or (I = FA4 - 1) or (J = 0) or (J = FA8 - 1);
          if Edge then
          begin
            R := Cell.dep_008208A4;
            if dep_00829120(F118, L10, R.A, R.C, R.B, R.D) then
            begin
              Cell.F29 := True;
              Cell.F28 := True;
              Cell.dep_00820D38(C);
            end;
          end
          else
          begin
            V70.X := Cell.dep_008206C0;
            V70.Y := 0;
            V70.Z := Cell.dep_0082075C;
            V64.X := Cell.dep_008207F8.X;
            V64.Y := 0;
            V64.Z := Cell.dep_008207F8.Y;
            if (I < FC8) or (I > FD0) or (J < FCC) or (J > FD4) or (dep_004A582C(C.FE0, V70) <= Radius) then
              if dep_004A2A60(dep_004A2504(F100, V64), dep_004A2504(F10C, V64)).Y * N.Y > 0 then
                if dep_00828FC0(F118, F124, F130, F13C, V70.X, V70.Z) then
                begin
                  Cell.F29 := True;
                  Cell.F28 := True;
                  Cell.dep_00820E9C(C);
                end;
          end;
        end;
      end;
    dep_00825418(C);
  end;
  dep_008263A0(C, False);
  dep_00826FA0(C);
  dep_008272E0(C, False);
  dep_00827688(C);
  dep_00825FE0(C);
  if F1C4 <> nil then
  begin
    Saved := F150;
    F1C4.FOn(C, F1C4);
    dep_0089E0F0(F1C4.F4, 0);
  end;
  if F1CC <> nil then dep_00826288(C, F1D0, F1CC, 0);
  if F1C8 <> nil then dep_00826F88(C, F1C8);
  if dep_008FAB8C > 0 then
  begin
    F58.dep_0081EAA8(C, X11, X12, X14, X18, X19);
    dep_00826AD8(C);
    F58.dep_0081EBA4(C, X11, X12, X14, X18, X19);
  end;
  if F1C4 <> nil then F150 := Saved;
  C.F60 := S60;
  C.F61 := S61;
  C.F62 := S62;
end;

end.
