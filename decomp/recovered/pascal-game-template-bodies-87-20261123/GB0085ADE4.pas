unit GB0085ADE4;
interface
type
TXLightShader = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: Integer;
  F9C: Integer;
  FA0: array[1..8] of Integer;
  procedure sub_0085ADE4;
end;
implementation
procedure TXLightShader.sub_0085ADE4;
begin
  if F9C < 8 then begin
    Inc(F9C);
    FA0[F9C] := F98;
  end;
end;
end.