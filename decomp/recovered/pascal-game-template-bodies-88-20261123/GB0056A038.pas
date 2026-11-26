unit GB0056A038;
//SYM TX.sub_0056A038
interface
type
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  Pad1: array[0..$12C-$B8-1] of Byte;
  F12C: Integer;
  F130: Integer;
  F134: Integer;
  procedure dep_00569C98;
  procedure sub_0056A038(S: Single);
end;
function dep_004A6A5C(S: Single): Integer;
implementation
procedure TX.dep_00569C98; begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_0056A038(S: Single);
begin
  if F12C <> -1 then begin
    F12C := F130 + dep_004A6A5C((F134 - F130) * S);
  end else begin
    FB4 := FAC + dep_004A6A5C((FB0 - FAC) * S);
    dep_00569C98;
  end;
end;
end.
