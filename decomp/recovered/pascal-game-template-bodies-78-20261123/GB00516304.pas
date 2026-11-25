unit GB00516304;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TS18 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Boolean;
  Pad1: array[0..50] of Byte;
  F40: TES;
end;
TRP = record A, B: Integer; end;
PRP = ^TRP;
TR16 = record A, B, C, D: Integer; end;
TS = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TS18;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  Pad2: array[0..3] of Byte;
  F28: Double;
  procedure dep_00516A80(D: Double);
  function dep_00516980: Boolean;
  function dep_00516C9C(const R: TR16): Boolean;
end;
TFC = class(TObject)
  procedure dep_004CA428(var R: TR16);
end;
TF20 = class(TObject)
  function dep_0051706C(const P: TRP): TS;
  procedure dep_0089DE54(const P: TRP);
end;
TF24 = class(TObject)
  procedure dep_00517064(const S: TRP);
end;
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TFC;
  Pad1: array[0..15] of Byte;
  F20: TF20;
  F24: TF24;
  Pad2: array[0..27] of Byte;
  F44: Single;
  F48: Single;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v28(S: TS); virtual;
  procedure v2C; virtual;
  procedure v30(S: TS); virtual;
  procedure v34; virtual;
  function v38(S: TS): Integer; virtual;
  procedure dep_00515C48(S: TS);
  procedure sub_00516304(P: PRP);
end;
implementation
procedure TS.dep_00516A80(D: Double); begin end;
function TS.dep_00516980: Boolean; begin Result := False; end;
function TS.dep_00516C9C(const R: TR16): Boolean; begin Result := False; end;
procedure TFC.dep_004CA428(var R: TR16); begin end;
function TF20.dep_0051706C(const P: TRP): TS; begin Result := nil; end;
procedure TF20.dep_0089DE54(const P: TRP); begin end;
procedure TF24.dep_00517064(const S: TRP); begin end;
procedure TX.v0; begin end;
procedure TX.v1; begin end;
procedure TX.v2; begin end;
procedure TX.v3; begin end;
procedure TX.v4; begin end;
procedure TX.v5; begin end;
procedure TX.v6; begin end;
procedure TX.v7; begin end;
procedure TX.v8; begin end;
procedure TX.v9; begin end;

procedure TX.v28(S: TS); begin end;
procedure TX.v2C; begin end;
procedure TX.v30(S: TS); begin end;
procedure TX.v34; begin end;
function TX.v38(S: TS): Integer; begin Result := 0; end;
procedure TX.dep_00515C48(S: TS); begin end;
procedure TX.sub_00516304(P: PRP);
var S: TS; R: TR16;
begin
  P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P; 
  S := F20.dep_0051706C(P^);
  S.dep_00516A80(F48);
  if not S.dep_00516980 then begin
    dep_00515C48(S);
    Exit;
  end;
  FC.dep_004CA428(R);
  if not S.dep_00516C9C(R) then begin
    if S.F18.FC then
      dep_00515C48(S)
    else begin
      S.F20 := v38(S);
      S.F28 := F44;
      v30(S);
      F20.dep_0089DE54(P^);
      F24.dep_00517064(PRP(S)^);
    end;
    Exit;
  end;
  if e1 in S.F18.F40 then begin
    S.F20 := 0;
    S.F28 := F44;
    v30(S);
    F20.dep_0089DE54(P^);
    F24.dep_00517064(PRP(S)^);
    S.F18.F40 := S.F18.F40 - [e1];
    Exit;
  end;
  if e2 in S.F18.F40 then begin
    S.F18.F40 := S.F18.F40 - [e2];
    v28(S);
  end;
end;
end.
