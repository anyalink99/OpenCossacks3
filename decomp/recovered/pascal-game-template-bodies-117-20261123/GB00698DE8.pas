unit GB00698DE8;
interface
type
TV3 = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TR5C = class(TObject) Pad: array[0..3] of Byte; F8, FC: Integer; end;
TLBase = class(TObject) function dep_00425DDC: Integer; end;
TItB = class(TObject) Pad: array[0..$2C-5] of Byte; F2C: Integer; F30: Byte; end;
TLB = class(TLBase) function dep_00749CEC(I: Integer): TItB; end;
TItA = class(TObject) Pad: array[0..$14-5] of Byte; F14: string; Pad2: array[0..3] of Byte; F1C: TLB; end;
TLA = class(TLBase) function dep_0074A2B8(I: Integer): TItA; end;
TE = class(TObject) Pad: array[0..$14-5] of Byte; F14: TV3; F20: TV3; end;
TLC = class(TObject) Pad: array[0..7] of Byte; FC: Integer;
  function dep_0089DF30(I: Integer): TE; end;
T168 = class(TObject) Pad: array[0..$30-5] of Byte; F30: TLA; Pad2: array[0..$7C-$34-1] of Byte; F7C: TLC; end;
T4C = class(TObject) Pad: array[0..$5C-5] of Byte; F5C: TR5C; Pad2: array[0..$168-$60-1] of Byte; F168: T168; end;
TGame = class(TObject) Pad: array[0..$4C-5] of Byte; F4C: T4C; end;
TU44 = class(TObject) function dep_00890D28: TV3; end;
TU = class(TObject) Pad: array[0..$44-5] of Byte; F44: TU44;
  function dep_004CA7DC: Single;
  function dep_004CA3B8: TV4; end;
TObj8 = class(TObject) Pad: array[0..$C-5] of Byte; FC: string;
  function dep_0078E3F4(A: Integer): TU; end;
TGame2 = class(TGame) function dep_00706180(A: Integer): TObj8; end;
function dep_00705944: TGame2;
procedure dep_004A2188(var R: TV3; X, Y, Z: Single);
function dep_005103E0(const A, B: TV3): Single;
procedure dep_004A2504(const A, B: TV3; var R: TV3);
procedure dep_004A328C(var V: TV3);
procedure dep_004A359C(var V: TV3);
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A215C(const V: TV4): TV3;
function dep_0050DFF8(var X, Y: Single; AX, AZ, BX, BZ, CX, CZ, DX, DZ: Single): Boolean;
function sub_00698DE8(A1, A2, A3, A: Integer): Pointer;
implementation
function TLBase.dep_00425DDC: Integer; begin Result := 0; end;
function TLB.dep_00749CEC(I: Integer): TItB; begin Result := nil; end;
function TLA.dep_0074A2B8(I: Integer): TItA; begin Result := nil; end;
function TLC.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
function TU44.dep_00890D28: TV3; begin end;
function TU.dep_004CA7DC: Single; begin Result := 0; end;
function TU.dep_004CA3B8: TV4; begin end;
function TObj8.dep_0078E3F4(A: Integer): TU; begin Result := nil; end;
function TGame2.dep_00706180(A: Integer): TObj8; begin Result := nil; end;
function dep_00705944: TGame2; begin Result := nil; end;
procedure dep_004A2188(var R: TV3; X, Y, Z: Single); begin end;
function dep_005103E0(const A, B: TV3): Single; begin Result := 0; end;
procedure dep_004A2504(const A, B: TV3; var R: TV3); begin end;
procedure dep_004A328C(var V: TV3); begin end;
procedure dep_004A359C(var V: TV3); begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A215C(const V: TV4): TV3; begin end;
function dep_0050DFF8(var X, Y: Single; AX, AZ, BX, BZ, CX, CZ, DX, DZ: Single): Boolean; begin Result := False; end;
function sub_00698DE8(A1, A2, A3, A: Integer): Pointer;
var Obj: TObj8; I, J: Integer; X, Y, Dist, Best: Single; Found: Boolean;
  V40, P4C, P58, P64, P70: TV3; C: array[0..3] of TV3;
  U: TU; E: TE; K: Integer;
begin
  Obj := dep_00705944.dep_00706180(A);
  Result := nil;
  if Obj = nil then Exit;
  with dep_00705944.F4C.F5C do begin
    dep_004A2188(C[0], -F8 / 2, 0, -FC / 2);
    dep_004A2188(C[1], -F8 / 2, 0, FC / 2);
    dep_004A2188(C[2], F8 / 2, 0, FC / 2);
    dep_004A2188(C[3], F8 / 2, 0, -FC / 2);
  end;
  Best := -1;
  for I := 0 to dep_00705944.F4C.F168.F30.dep_00425DDC - 1 do
    if dep_00705944.F4C.F168.F30.dep_0074A2B8(I).F14 = Obj.FC then
      with dep_00705944.F4C.F168.F30.dep_0074A2B8(I).F1C do
        for J := 0 to dep_00425DDC - 1 do
          if dep_00749CEC(J).F30 = 2 then begin
            Found := False;
            U := Obj.dep_0078E3F4(dep_00749CEC(J).F2C);
            for K := 0 to dep_00705944.F4C.F168.F7C.FC - 1 do begin
              E := dep_00705944.F4C.F168.F7C.dep_0089DF30(K);
              E := E; U := U;
              if (dep_005103E0(E.F14, U.F44.dep_00890D28) >= U.dep_004CA7DC) and
                (dep_005103E0(E.F20, U.F44.dep_00890D28) >= U.dep_004CA7DC) then begin
                  dep_004A2504(E.F14, E.F20, V40);
                  V40.Y := 0;
                  dep_004A328C(V40);
                  P4C := dep_004A2338(E.F14, dep_004A368C(V40, U.dep_004CA7DC));
                  P58 := dep_004A2338(E.F20, dep_004A368C(V40, -U.dep_004CA7DC));
                  P64 := U.F44.dep_00890D28;
                  V40 := dep_004A215C(U.dep_004CA3B8);
                  dep_004A359C(V40);
                  V40.Y := 0;
                  dep_004A328C(V40);
                  with dep_00705944.F4C.F5C do
                    P70 := dep_004A2338(P64, dep_004A368C(V40, F8 + FC));
                  if dep_0050DFF8(X, Y, P4C.X, P4C.Z, P58.X, P58.Z, P64.X, P64.Z, P70.X, P70.Z) then begin
                    Found := True;
                    Break;
                  end;
                end;
            end;
            if not Found then begin
              Dist := 0;
              for K := 0 to 3 do begin
                P4C := C[K];
                P58 := C[(K + 1) mod 4];
                if dep_0050DFF8(X, Y, P4C.X, P4C.Z, P58.X, P58.Z, P64.X, P64.Z, P70.X, P70.Z) then begin
                  Dist := Sqrt(Sqr(X - P64.X) + Sqr(Y - P64.Z));
                  Break;
                end;
              end;
              if Dist > Best then begin
                Result := U;
                Best := Dist;
              end;
            end;
          end;
end;
end.
