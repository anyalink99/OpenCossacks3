unit GB0051641C;
interface
type
TS8 = set of 0..7;
TVec4 = record X, Y, Z, W: Single; end;
TK = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Integer;
end;
TR = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Boolean;
  Pad1: array[0..10] of Byte;
  F18: Integer;
  Pad2: array[0..$27] of Byte;
  F44: Integer;
  function dep_005151E8: TK;
end;
TE = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TR;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  Pad2: array[0..3] of Byte;
  F28: Double;
  F30: TS8;
  procedure dep_00516A80(D: Double);
  function dep_00516980: Boolean;
  function dep_00516C9C(const V: TVec4): Boolean;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0051706C(I: Integer): TE;
  procedure dep_00517064(E: TE);
  procedure dep_0089DE54(I: Integer);
end;
TC = class(TObject)
  function dep_004CA428: TVec4;
end;
TP = class(TObject)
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
  procedure V12(E: TE); virtual;
  procedure V13; virtual;
  function V14(E: TE): Integer; virtual;
  function V15(E: TE): Integer; virtual;
  procedure V16; virtual;
  function V17(I: Integer): Boolean; virtual;
  procedure V18(K: TK); virtual;
end;
TV0051641C = class(TP)
  Pad0: array[0..7] of Byte;
  FC: TC;
  Pad1: array[0..$F] of Byte;
  F20: TL;
  F24: TL;
  F28: Integer;
  Pad2: array[0..$17] of Byte;
  F44: Single;
  procedure V12(E: TE); override;
  function V14(E: TE): Integer; override;
  function V15(E: TE): Integer; override;
  function V17(I: Integer): Boolean; override;
  procedure V18(K: TK); override;
  procedure dep_00515C48(E: TE);
  procedure dep_00515ABC(E: TE);
  procedure dep_00515B34(E: TE);
  procedure sub_0051641C(Index: Integer; S: Single);
end;
implementation
procedure TV0051641C.V12(E: TE); begin end;
function TV0051641C.V14(E: TE): Integer; begin Result := 0; end;
function TV0051641C.V15(E: TE): Integer; begin Result := 0; end;
function TV0051641C.V17(I: Integer): Boolean; begin Result := False; end;
procedure TV0051641C.V18(K: TK); begin end;
function TR.dep_005151E8: TK; begin Result := nil; end;
procedure TE.dep_00516A80(D: Double); begin end;
function TE.dep_00516980: Boolean; begin Result := False; end;
function TE.dep_00516C9C(const V: TVec4): Boolean; begin Result := False; end;
function TL.dep_0051706C(I: Integer): TE; begin Result := nil; end;
procedure TL.dep_00517064(E: TE); begin end;
procedure TL.dep_0089DE54(I: Integer); begin end;
function TC.dep_004CA428: TVec4; begin Result.X := 0; end;
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.V2; begin end;
procedure TP.V3; begin end;
procedure TP.V4; begin end;
procedure TP.V5; begin end;
procedure TP.V6; begin end;
procedure TP.V7; begin end;
procedure TP.V8; begin end;
procedure TP.V9; begin end;
procedure TP.V10; begin end;
procedure TP.V11; begin end;
procedure TP.V12(E: TE); begin end;
procedure TP.V13; begin end;
function TP.V14(E: TE): Integer; begin Result := 0; end;
function TP.V15(E: TE): Integer; begin Result := 0; end;
procedure TP.V16; begin end;
function TP.V17(I: Integer): Boolean; begin Result := False; end;
procedure TP.V18(K: TK); begin end;
procedure TV0051641C.dep_00515C48(E: TE); begin end;
procedure TV0051641C.dep_00515ABC(E: TE); begin end;
procedure TV0051641C.dep_00515B34(E: TE); begin end;
procedure TV0051641C.sub_0051641C(Index: Integer; S: Single);
label L; var I: Integer; V: TVec4; K: TE; N: Integer; Q: TK; E: TE;
begin
  if False then goto L;
  E := F24.dep_0051706C(Index);
  E.dep_00516A80(S);
  if not E.dep_00516980 then Exit;
  Q := E.F18.dep_005151E8;
  if E.F30 <> [] then Exit;
  if Q = nil then Exit;
  if not V17(Q.F14) then V18(Q);
  V := FC.dep_004CA428;
  if not E.dep_00516C9C(V) then begin
    if E.F18.FC then dep_00515C48(E);
    Exit;
  end;
  N := V15(E);
  dep_00515ABC(E);
  if N < E.F20 then begin
    if E.F18.F44 <= 1 then begin
      dep_00515C48(E);
      Exit;
    end;
    if N <> 0 then E.F20 := E.F20 mod N;
  end;
  if F20.FC >= F28 then begin
  if E.F18.F18 <> 0 then
  for I := F20.FC - 1 downto 0 do begin
L:  K := F20.dep_0051706C(I);
    if K.F18.F18 < E.F18.F18 then begin
      K.F20 := V14(K);
      K.F28 := F44;
      V12(K);
      F20.dep_0089DE54(I);
      F24.dep_00517064(K);
      dep_00515B34(E);
      Break;
    end;
  end;
  end else dep_00515B34(E);
end;
end.
