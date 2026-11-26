unit GB006074EC;
//sym TX.sub_006074EC
interface
type
TX = class(TObject)
  function dep_0044A494(P: Pointer): Integer;
  procedure dep_0060749C(P: Pointer; Buf: PChar; N: Integer; var B: Byte);
  procedure sub_006074EC(P: Pointer; S: PAnsiString);
end;
function dep_0040D690(P: PChar): Integer;
implementation
function dep_0040D690(P: PChar): Integer; begin Result := 0; end;
function TX.dep_0044A494(P: Pointer): Integer; begin Result := 0; end;
procedure TX.dep_0060749C(P: Pointer; Buf: PChar; N: Integer; var B: Byte); begin end;
procedure TX.sub_006074EC(P: Pointer; S: PAnsiString);
var N: Integer; B: Byte;
begin
  S := S;
  N := N;
  N := dep_0044A494(P);
  if N > 0 then begin
    SetString(S^, nil, N);
    dep_0060749C(P, PChar(S^), N, B);
    if (B = 1) or (B = 2) then
      SetLength(S^, dep_0040D690(PChar(S^)))
    else
      S^ := '';
  end else
    S^ := '';
end;
end.
