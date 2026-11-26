unit GB005723AC;
{$G+}
interface
uses GC005723AC;
type
{$A1}
TX = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Integer;
  Pad1: array[0..$335-$2C-1] of Byte;
  F335: Boolean;
  function dep_0057230C(B: Cardinal): Boolean;
  function dep_00572594(Src: Cardinal): Boolean;
  procedure dep_00572510(Src: Cardinal);
  function sub_005723AC(Src: Cardinal): Boolean;
end;
{$A8}
procedure dep_00570C78;
implementation
function TX.dep_0057230C(B: Cardinal): Boolean; begin Result := False; end;
function TX.dep_00572594(Src: Cardinal): Boolean; begin Result := False; end;
procedure TX.dep_00572510(Src: Cardinal); begin end;
procedure dep_00570C78; begin end;
function TX.sub_005723AC(Src: Cardinal): Boolean;
var B: Cardinal; N: Integer;
begin
  if Src <> 0 then
  begin
    Result := False;
    dep_009034F8(Src, $1016, @N);
    while N > 0 do
    begin
      dep_00903534(Src, 1, @B);
      dep_00570C78;
      Result := dep_0057230C(B);
      if Result then
      begin
        dep_00903530(Src, 1, @B);
        dep_00570C78;
      end
      else
      begin
        dep_009037EC(@F28, 0);
        dep_00903530(Src, 1, @B);
        dep_00570C78;
        if not dep_00572594(Src) then
        begin
          dep_00572510(Src);
          F335 := True;
        end;
      end;
      Dec(N);
    end;
  end
  else
    Result := False;
end;
end.
