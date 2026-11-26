unit GB00774CEC;
interface
type
TMat = array[0..15] of Single;
TO50 = class(TObject)
  Pad: array[0..$B0-4-1] of Byte;
  FB0: TMat;
end;
TO5C = class(TObject)
  Pad: array[0..$50-4-1] of Byte;
  F50: TO50;
end;
TO44 = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: Single;
  F20: Single;
end;
TP = class(TObject)
  Pad: array[0..$3C-4-1] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad1: array[0..$102-$44-1] of Byte;
  F102: Boolean;
end;
TX = class(TObject)
  Pad: array[0..$44-4-1] of Byte;
  F44: TO44;
  Pad1: array[0..$5C-$48-1] of Byte;
  F5C: TO5C;
  Pad2: array[0..$A8-$60-1] of Byte;
  FA8: Single;
  FAC: Single;
  procedure dep_00775428(P: TP);
  procedure dep_00774DE8(P: TP);
  procedure dep_00775800(P: TP);
  procedure sub_00774CEC(P: TP);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD54(M: Pointer); stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDBC; stdcall;
function dep_004A6A5C(V: Single): Integer;
implementation
procedure TX.dep_00775428(P: TP); begin end;
procedure TX.dep_00774DE8(P: TP); begin end;
procedure TX.dep_00775800(P: TP); begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD54(M: Pointer); stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
procedure TX.sub_00774CEC(P: TP);
begin
  if not P.F102 then
  begin
    dep_004AFD74($1700);
    dep_004AFDCC;
    dep_004AFD54(@F5C.F50.FB0);
    dep_004AFDEC(2 / FA8, 2 / FAC, 1);
    dep_004AFC5C(dep_004A6A5C(F44.F1C), dep_004A6A5C(-F44.F20), dep_004A6A5C(FA8), dep_004A6A5C(FAC));
    dep_004AFD74($1701);
    dep_004AFDCC;
    dep_004AFD4C;
    dep_00775428(P);
    dep_00774DE8(P);
    dep_00775800(P);
    dep_004AFDBC;
    dep_004AFD74($1700);
    dep_004AFDBC;
    dep_004AFC5C(0, 0, P.F3C, P.F40);
  end;
end;
end.