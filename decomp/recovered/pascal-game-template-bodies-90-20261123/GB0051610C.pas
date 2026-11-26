unit GB0051610C;
interface
type
TFlags = set of 0..7;
TR = record B: TFlags; Pad: array[0..6] of Byte; end;
TQ = class(TObject)
  Pad: array[0..$45-4] of Byte;
  F46: Byte;
end;
TY = class(TObject)
  Pad: array[0..$17-4] of Byte;
  F18: TObject;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Double;
  F30: TFlags;
  F31: Byte;
  F32: Boolean;
end;
TA = class(TObject)
  procedure dep_0089E038(P: TY);
end;
TB = class(TObject)
  procedure dep_00517064(P: TY);
end;
TX = class(TObject)
  Pad: array[0..$1F-4] of Byte;
  F20: TA;
  F24: TB;
  Pad2: array[0..$43-$28] of Byte;
  F44: Single;
  Pad3: array[0..$53-$48] of Byte;
  F54: array[0..255] of TR;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12(P: TY); virtual; procedure V13; virtual;
  function V14(P: TY): Integer; virtual;
  procedure dep_00515ABC(P: TY);
  procedure sub_0051610C(P: TY; A: Boolean; B: Boolean);
end;
function dep_005151E8(P: TObject): TQ;
implementation
function dep_005151E8(P: TObject): TQ; begin Result := nil; end;
procedure TA.dep_0089E038(P: TY); begin end;
procedure TB.dep_00517064(P: TY); begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end;
procedure TX.V8; begin end; procedure TX.V9; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end;
procedure TX.V12(P: TY); begin end; procedure TX.V13; begin end;
function TX.V14(P: TY): Integer; begin Result := 0; end;
procedure TX.dep_00515ABC(P: TY); begin end;
procedure TX.sub_0051610C(P: TY; A: Boolean; B: Boolean);
begin
  if A then
  begin
    if not (1 in P.F30) then
    begin
      if 2 in P.F30 then
      begin
        P.F20 := V14(P);
        P.F28 := F44;
        V12(P);
        if B then
        begin
          F20.dep_0089E038(P);
          F24.dep_00517064(P);
        end;
      end
      else
        dep_00515ABC(P);
      P.F30 := P.F30 + [1];
    end;
  end
  else if 1 in P.F30 then
  begin
    if not P.F32 then
      if (dep_005151E8(P.F18) = nil) or not (1 in F54[dep_005151E8(P.F18).F46].B) then
        P.F30 := P.F30 - [1];
    P.F28 := F44;
  end;
end;
end.
