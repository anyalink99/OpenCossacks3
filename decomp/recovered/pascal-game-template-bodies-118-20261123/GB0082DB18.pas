unit GB0082DB18;
interface
type
TE = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Byte;
end;
TS = class(TObject)
  function dep_0082E3DC: Integer;
  function dep_0082E2F4(I: Integer): TE;
end;
PPtrs = ^TPtrs;
TPtrs = array[0..100000] of Pointer;
TQ = class(TObject)
  F4: Integer;
  F8: PPtrs;
  FC: Integer;
end;
TF = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: string;
  procedure dep_004F0798(const S: string);
end;
TM = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(I: Integer): TF;
  procedure dep_004F0BDC(I: Integer; F: TF);
  procedure dep_00425D38;
end;
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(I: Integer): string; virtual;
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
  function Add(const S: string): Integer; virtual;
  constructor dep_00404544;
end;
TSLC = class of TSL;
TIL = class(TObject)
  F4: Integer;
  F8: Integer;
  constructor dep_004AA4E4;
  procedure dep_004AA56C(I: Integer);
  function dep_004AA618(I: Integer): Integer;
end;
TILC = class of TIL;
TOb = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TM;
  constructor dep_004F0DF4(X: TObject);
  procedure dep_004F0ED4(M: TM);
end;
TObC = class of TOb;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TM;
  procedure sub_0082DB18(P1: TS; P2: TQ);
end;
var dep_004229D8: TSLC;
var dep_004A8D5C: TILC;
var dep_004E9064: TObC;
function dep_0082DAB4(E: TE; P: TS): Boolean;
implementation
function TS.dep_0082E3DC: Integer; begin Result := 0; end;
function TS.dep_0082E2F4(I: Integer): TE; begin Result := nil; end;
procedure TF.dep_004F0798(const S: string); begin end;
function TM.dep_00425DDC: Integer; begin Result := 0; end;
function TM.dep_004F0BE4(I: Integer): TF; begin Result := nil; end;
procedure TM.dep_004F0BDC(I: Integer; F: TF); begin end;
procedure TM.dep_00425D38; begin end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V4; begin end;
procedure TSL.V5; begin end;
procedure TSL.V6; begin end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9; begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
function TSL.Get(I: Integer): string; begin Result := ''; end;
function TSL.Add(const S: string): Integer; begin Result := 0; end;
constructor TSL.dep_00404544; begin end;
constructor TIL.dep_004AA4E4; begin end;
procedure TIL.dep_004AA56C(I: Integer); begin end;
function TIL.dep_004AA618(I: Integer): Integer; begin Result := 0; end;
constructor TOb.dep_004F0DF4(X: TObject); begin end;
procedure TOb.dep_004F0ED4(M: TM); begin end;
function dep_0082DAB4(E: TE; P: TS): Boolean; begin Result := False; end;
procedure TX.sub_0082DB18(P1: TS; P2: TQ);
var SA: Pointer absolute Self; PA: Pointer absolute P1; QA: Pointer absolute P2; N: Integer; SL: TSL; IL: TIL; Map: array of Integer; I, J: Integer; O: TOb;
begin
if (Self <> nil) and (P1 <> nil) then
begin
  SetLength(Map, F34.dep_00425DDC + 1);
  for I := 0 to F34.dep_00425DDC - 1 do Map[I] := -1;
  N := 0;
  SL := dep_004229D8.dep_00404544;
  IL := dep_004A8D5C.dep_004AA4E4;
  for I := 0 to P1.dep_0082E3DC - 1 do
    if P1.dep_0082E2F4(I) <> nil then
      case P1.dep_0082E2F4(I).FC of
        0: begin
          J := P1.dep_0082E2F4(I).F8;
          if J < F34.dep_00425DDC then
          begin
            IL.dep_004AA56C(J);
            SL.Add(F34.dep_004F0BE4(J).F10);
            P1.dep_0082E2F4(I).F8 := N;
            Inc(N);
          end;
        end;
        1: begin
          J := P1.dep_0082E2F4(I).F4;
          if J < F34.dep_00425DDC then
          begin
            if Map[J] = -1 then
            begin
              IL.dep_004AA56C(J);
              SL.Add(F34.dep_004F0BE4(J).F10);
              Map[J] := N;
              Inc(N);
            end;
            P1.dep_0082E2F4(I).F4 := Map[J];
            J := P1.dep_0082E2F4(I).F8;
            if J < F34.dep_00425DDC then
            begin
              IL.dep_004AA56C(J);
              SL.Add(F34.dep_004F0BE4(J).F10);
              P1.dep_0082E2F4(I).F8 := N;
              Inc(N);
            end;
          end;
        end;
      end;
  for I := 0 to P2.FC - 1 do
    if P2.F8^[I] <> nil then
      if not dep_0082DAB4(TE(P2.F8^[I]), P1) then
        case TE(P2.F8^[I]).FC of
          0: begin
            J := TE(P2.F8^[I]).F8;
            if J < F34.dep_00425DDC then
            begin
              IL.dep_004AA56C(J);
              TE(P2.F8^[I]).F8 := N;
              SL.Add(F34.dep_004F0BE4(J).F10);
              Inc(N);
            end;
          end;
          1: begin
            J := TE(P2.F8^[I]).F4;
            if J < F34.dep_00425DDC then
            begin
              if Map[J] = -1 then
              begin
                IL.dep_004AA56C(J);
                TE(P2.F8^[I]).F4 := N;
                SL.Add(F34.dep_004F0BE4(J).F10);
                Map[J] := N;
                Inc(N);
              end;
              P1.dep_0082E2F4(I).F4 := Map[J];
              J := TE(P2.F8^[I]).F8;
              if J < F34.dep_00425DDC then
              begin
                IL.dep_004AA56C(J);
                TE(P2.F8^[I]).F8 := N;
                SL.Add(F34.dep_004F0BE4(J).F10);
                Inc(N);
              end;
            end;
          end;
        end;
  O := dep_004E9064.dep_004F0DF4(Self);
  O.dep_004F0ED4(F34);
  for I := 0 to IL.F8 - 1 do
    if I < F34.dep_00425DDC then
      if IL.dep_004AA618(I) < O.F34.dep_00425DDC then
        F34.dep_004F0BDC(I, O.F34.dep_004F0BE4(IL.dep_004AA618(I)));
  O.F34.dep_00425D38;
  O.Free;
  for I := 0 to IL.F8 - 1 do
    if I < F34.dep_00425DDC then
      F34.dep_004F0BE4(I).dep_004F0798(SL.Get(I));
  SL.Free;
  IL.Free;
  Map := nil;
end;
end;
end.
