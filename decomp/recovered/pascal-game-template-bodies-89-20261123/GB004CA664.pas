unit GB004CA664;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21(P: Pointer); virtual; abstract;
  function dep_004CA218: TVec4;
  procedure sub_004CA664(P: Pointer);
end;
procedure dep_004A3664(P: Pointer; const V: TVec4);
implementation
function TX.dep_004CA218: TVec4; begin end;
procedure dep_004A3664(P: Pointer; const V: TVec4); begin end;
procedure TX.sub_004CA664(P: Pointer);
begin
  V21(P);
  dep_004A3664(P, dep_004CA218);
end;
end.
