//008776B8 241 GB008776B8.TX.sub_008776B8 @TX.sub_008776B8
unit GB008776B8;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TR = class(TObject)
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
  procedure dep_0089667C(var V: TVec4; const N: AnsiString; K: Integer);
  procedure dep_00895E58(var W: Integer; const N: AnsiString);
  procedure dep_00895F10(var S: Single; const N: AnsiString);
end;
TC = class(TObject)
  procedure dep_004E9A90(const V: TVec4);
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TC;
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
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure dep_v38(B: Boolean); virtual;
  procedure dep_00877408(B: Boolean);
  procedure dep_008773A4(W: Word);
  procedure dep_008773C0(S: Single);
  function sub_008776B8(P: TR): Boolean;
end;
var dep_008FBD00: PVec4;
implementation
procedure TR.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
procedure TR.dep_0089667C(var V: TVec4; const N: AnsiString; K: Integer); begin end;
procedure TR.dep_00895E58(var W: Integer; const N: AnsiString); begin end;
procedure TR.dep_00895F10(var S: Single; const N: AnsiString); begin end;
procedure TC.dep_004E9A90(const V: TVec4); begin end;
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
procedure TX.v10; begin end;
procedure TX.v11; begin end;
procedure TX.v12; begin end;
procedure TX.v13; begin end;
procedure TX.dep_v38(B: Boolean); begin end;
procedure TX.dep_00877408(B: Boolean); begin end;
procedure TX.dep_008773A4(W: Word); begin end;
procedure TX.dep_008773C0(S: Single); begin end;
function TX.sub_008776B8(P: TR): Boolean;
var U: AnsiString; W: Integer; B: Boolean; S: Single; V: TVec4;
begin
  Result := False;
    if P <> nil then begin
    B := False;
    P.dep_00895DFC(B, 'AntiAliased');
    dep_00877408(B);
    V := dep_008FBD00^;
    P.dep_0089667C(V, 'LineColor', 4);
    FA8.dep_004E9A90(V);
    W := $FFFF;
    P.dep_00895E58(W, 'LinePattern');
    dep_008773A4(W);
    S := 1;
    P.dep_00895F10(S, 'LineWidth');
    dep_008773C0(S);
    B := False;
    P.dep_00895DFC(B, 'Visible');
    dep_v38(B);
    Result := True;
    end;
end;
end.
