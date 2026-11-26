unit GB0057B0F8;
interface
type
TY = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  procedure dep_004D10C8(A, B, C: Integer);
  function dep_004D1308: Boolean;
  procedure dep_004D24D8(P: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TY;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..$5C-$3C-1] of Byte;
  F5C: Pointer;
  Pad2: array[0..$FC-$60-1] of Byte;
  FFC: Boolean;
  procedure sub_0057B0F8(P: Integer);
end;
function dep_004BDC7C: Boolean;
implementation
procedure TY.dep_004D10C8(A, B, C: Integer); begin end;
function TY.dep_004D1308: Boolean; begin Result := False; end;
procedure TY.dep_004D24D8(P: Integer); begin end;
function dep_004BDC7C: Boolean; begin Result := False; end;
procedure TX.sub_0057B0F8(P: Integer);
begin
  if dep_004BDC7C and not FFC and (F5C <> nil) then begin
    if F30.F20 = 0 then F30.dep_004D10C8(0, 0, 1);
    if F30.dep_004D1308 and (F34 > 0) and (F38 > 0) then F30.dep_004D24D8(P);
  end;
end;
end.
