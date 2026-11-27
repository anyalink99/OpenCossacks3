unit GB00515B34;
interface
type
TS8 = set of 0..7;
TW2 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TS8;
  Pad1: array[0..18] of Byte;
  F54: Integer;
end;
TP = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW2;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  Pad2: array[0..11] of Byte;
  F30: TS8;
end;
TQ = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  Pad1: array[0..45] of Byte;
  F46: Byte;
end;
TW3 = class(TObject)
  procedure dep_0089E038(P: TP);
end;
TW4 = class(TObject)
  procedure dep_00517064(P: TP);
end;
TE = record S: TS8; Pad: array[0..6] of Byte; end;
TV00515B34 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW4;
  F24: TW3;
  Pad1: array[0..43] of Byte;
  F54: array[0..255] of TE;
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
  procedure V10(P: TP); virtual;
  procedure V11(P: TP); virtual;
  procedure V12; virtual;
  procedure V13(P: TP; I: Integer); virtual;
  procedure V14; virtual;
  function V15(P: TP): Integer; virtual;
  procedure V16; virtual;
  function V17(I: Integer): Boolean; virtual;
  procedure dep_0051610C(P: TP; B: Boolean; I: Integer);
  procedure dep_00516054(P: TP; B: Boolean; I: Integer);
  procedure dep_00515C48(P: TP);
  procedure sub_00515B34(P: TP);
end;
function dep_005151E8(O: TW2): TQ;
function dep_004A6A5C(X: Single): Integer;
implementation
procedure TW3.dep_0089E038(P: TP); begin end;
procedure TW4.dep_00517064(P: TP); begin end;
procedure TV00515B34.V0; begin end; procedure TV00515B34.V1; begin end; procedure TV00515B34.V2; begin end;
procedure TV00515B34.V3; begin end; procedure TV00515B34.V4; begin end; procedure TV00515B34.V5; begin end;
procedure TV00515B34.V6; begin end; procedure TV00515B34.V7; begin end; procedure TV00515B34.V8; begin end;
procedure TV00515B34.V9; begin end;
procedure TV00515B34.V10(P: TP); begin end;
procedure TV00515B34.V11(P: TP); begin end;
procedure TV00515B34.V12; begin end;
procedure TV00515B34.V13(P: TP; I: Integer); begin end;
procedure TV00515B34.V14; begin end;
function TV00515B34.V15(P: TP): Integer; begin Result := 0; end;
procedure TV00515B34.V16; begin end;
function TV00515B34.V17(I: Integer): Boolean; begin Result := False; end;
procedure TV00515B34.dep_0051610C(P: TP; B: Boolean; I: Integer); begin end;
procedure TV00515B34.dep_00516054(P: TP; B: Boolean; I: Integer); begin end;
procedure TV00515B34.dep_00515C48(P: TP); begin end;
function dep_005151E8(O: TW2): TQ; begin Result := nil; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure TV00515B34.sub_00515B34(P: TP);
var Q: TQ;
begin
  Q := dep_005151E8(P.F18);
  Q := Q;
  Q := Q;
  if Q = nil then Exit;
  if V17(Q.F14) then begin
    if 1 in F54[Q.F46].S then dep_0051610C(P, True, 1);
    if 0 in F54[Q.F46].S then dep_00516054(P, True, 1);
    if [0, 1] * P.F30 <> [] then Exit;
    V11(P);
    if 2 in P.F30 then begin
      if P.F18.F54 > 0 then
        P.F20 := Random(dep_004A6A5C(V15(P) * P.F18.F54 / 100));
      Include(P.F18.F40, 2);
      F24.dep_0089E038(TP(Integer(P) * 1));
      P := P;
      F20.dep_00517064(TP(Integer(P) * 1));
      V13(P, P.F20);
      P.F18.F40 := [];
      V10(P);
      Exit;
    end;
  end;
  dep_00515C48(P);
end;
end.
