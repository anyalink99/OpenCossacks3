unit GB008136E0;
//va=8136E0
//size=196
//sym=TX.sub_008136E0
//keep=@TX.sub_008136E0
interface
type
PBoolean = ^Boolean;
PInteger = ^Integer;
TP1 = procedure(C: Integer); stdcall;
TD = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual;
  function V6: Integer; virtual;
  function V7: Integer; virtual;
end;
TQ = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TD;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  function dep_004ED28C: Integer;
  function dep_004ED284: Boolean;
end;
TP = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual;
  procedure V6(C: Integer); virtual;
end;
TT = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004C18C0(C, I, W, H, F, Z: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$170-5] of Byte;
  F170: TT;
  F174: Boolean;
  procedure dep_008136B4;
  procedure sub_008136E0(P: TP; C: Integer);
end;
var dep_008FC914: PBoolean; dep_008FBB90: PInteger;
procedure dep_004AFC34(A, B, C, D, E, F, G, H: Integer; P: Pointer); stdcall;
procedure dep_004C0710(T: TT);
implementation
procedure TD.V0; begin end; procedure TD.V1; begin end; procedure TD.V2; begin end; procedure TD.V3; begin end;
procedure TD.V4; begin end; procedure TD.V5; begin end;
function TD.V6: Integer; begin Result := 0; end;
function TD.V7: Integer; begin Result := 0; end;
procedure TQ.V0; begin end; procedure TQ.V1; begin end; procedure TQ.V2; begin end; procedure TQ.V3; begin end;
procedure TQ.V4; begin end;
function TQ.V5: Integer; begin Result := 0; end;
function TQ.dep_004ED28C: Integer; begin Result := 0; end;
function TQ.dep_004ED284: Boolean; begin Result := False; end;
procedure TP.V0; begin end; procedure TP.V1; begin end; procedure TP.V2; begin end; procedure TP.V3; begin end;
procedure TP.V4; begin end; procedure TP.V5; begin end;
procedure TP.V6(C: Integer); begin end;
procedure TT.dep_004C18C0(C, I, W, H, F, Z: Integer); begin end;
procedure TX.dep_008136B4; begin end;
procedure dep_004AFC34(A, B, C, D, E, F, G, H: Integer; P: Pointer); stdcall; begin end;
procedure dep_004C0710(T: TT); begin end;
procedure TX.sub_008136E0(P: TP; C: Integer);
var L: record V: Integer; end;
begin
  if not dep_008FC914^ then
  begin
    F174 := False;
    dep_008136B4;
    P.V6(C);
  end
  else
  begin
    with TQ(P) do
    begin
      L.V := dep_004ED28C;
      dep_004AFC34(C, 0, L.V, F24.V7, F24.V6, 0, $1908, $1401, nil);
      if dep_004ED284 then TP1(dep_008FBB90^ + 0)(C);
      dep_004C0710(Self.F170);
      Self.F170.dep_004C18C0(C, V5, F24.V7, F24.V6, Self.F170.F10, 0);
    end;
  end;
end;
end.
