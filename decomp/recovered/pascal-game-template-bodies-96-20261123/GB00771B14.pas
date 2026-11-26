unit GB00771B14;
interface
type
TW = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  function v18: Integer; virtual; abstract;
  function v1C: Integer; virtual; abstract;
end;
TB = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  function v14: Integer; virtual; abstract;
  procedure v18(P: Integer); virtual; abstract;
end;
TQ = class(TB)
  Pad: array[0..$24-5] of Byte;
  F24: TW;
  function dep_004ED28C: Integer;
  function dep_004ED284: Boolean;
end;
TT = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004C0710;
end;
TGLProc = procedure(A: Integer); stdcall;
TX = class(TObject)
  Pad: array[0..$190-5] of Byte;
  F190: Boolean;
  Pad2: array[0..$228-$191-1] of Byte;
  F228: TT;
  F22C: Boolean;
  procedure dep_00771C0C;
end;
var
  dep_008FC914: ^Boolean;
  dep_008FBB90: ^Integer;
procedure dep_004AFC34(A, B, C, D, E, F, G, H, I: Integer); stdcall;
procedure dep_004C18C0(T: TT; A, B, C, D, E, F: Integer);
procedure sub_00771B14(X: TX; P2: TB; P3: Integer);
implementation
function TQ.dep_004ED28C: Integer; begin Result := 0; end;
function TQ.dep_004ED284: Boolean; begin Result := False; end;
procedure TT.dep_004C0710; begin end;
procedure dep_004C18C0(T: TT; A, B, C, D, E, F: Integer); begin end;
procedure TX.dep_00771C0C; begin end;
procedure dep_004AFC34(A, B, C, D, E, F, G, H, I: Integer); stdcall; begin end;
procedure sub_00771B14(X: TX; P2: TB; P3: Integer);
var L: Integer;
begin
  if not dep_008FC914^ then begin
    X.F22C := False;
    X.dep_00771C0C;
    X.F190 := True;
    P2.v18(P3);
  end else
    with TQ(P2) do begin
      L := dep_004ED28C;
      dep_004AFC34(P3, 0, L, F24.v1C, F24.v18, 0, $1908, $1401, 0);
      if dep_004ED284 then
        TGLProc(dep_008FBB90^ + 0)(P3);
      X.F228.dep_004C0710;
      dep_004C18C0(X.F228, P3, v14, F24.v1C, F24.v18, X.F228.F10, 0);
    end;
end;
end.
