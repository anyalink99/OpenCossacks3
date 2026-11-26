unit GB004F862C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TG = record
  Pad0: array[0..$8C-1] of Byte;
  F8C: set of 0..15;
end;
PG = ^TG;
TR = class(TObject)
  Pad0: array[0..$64-4-1] of Byte;
  F64: Pointer;
end;
TV = class(TObject)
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
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V58(R: TR); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: Integer;
  function dep_004F8538(I: Integer): TV;
  procedure sub_004F862C(R: TR);
end;
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall;
procedure dep_004AFC8C(R, G, B: Single); stdcall;
procedure dep_004AFCA4(V: Pointer); stdcall;
procedure dep_0088F0E0(const G: TG; A: Byte; B: Boolean);
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V58(R: TR); begin end;
function TX.dep_004F8538(I: Integer): TV; begin Result := nil; end;
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall; begin end;
procedure dep_004AFC8C(R, G, B: Single); stdcall; begin end;
procedure dep_004AFCA4(V: Pointer); stdcall; begin end;
procedure dep_0088F0E0(const G: TG; A: Byte; B: Boolean); begin end;
procedure TX.sub_004F862C(R: TR);
var B, A: Boolean; V: TVec4; I: Integer;
begin
  A := 3 in PG(R.F64)^.F8C;
  B := 8 in PG(R.F64)^.F8C;
  dep_004AFBBC($B00, @V);
  dep_004AFC8C(1, 1, 1);
  for I := 0 to FC - 1 do
    dep_004F8538(I).V58(R);
  dep_004AFCA4(@V);
  dep_0088F0E0(PG(R.F64)^, 8, B);
  dep_0088F0E0(PG(R.F64)^, 3, A);
end;
end.
