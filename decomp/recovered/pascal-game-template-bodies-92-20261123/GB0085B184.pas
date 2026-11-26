// symbol=GB0085B184.TX.sub_0085B184 keep=@TX.sub_0085B184
unit GB0085B184;
interface
type
  TL = class(TObject)
    function dep_0085A864: Integer;
  end;
  TX = class(TObject)
    Pad0: array[0..$60-4-1] of Byte;
    F60: TL;
    Pad1: array[0..$7C-$64-1] of Byte;
    F7C: TL;
    F80: Byte;
    F81: Byte;
    Pad2: Word;
    F84: Integer;
    procedure sub_0085B184(N: Integer);
  end;
implementation
function TL.dep_0085A864: Integer; begin Result := 0; end;
procedure TX.sub_0085B184(N: Integer);
  procedure dep_0085B054;
  begin
    F84 := N;
  end;
begin
  if F80 = 1 then
  begin
    if (N >= 0) and (F60.dep_0085A864 > N) then
    begin
      F81 := 6;
      F84 := N;
    end
    else
      dep_0085B054;
  end
  else if F80 = 2 then
  begin
    if (N >= 0) and (F7C.dep_0085A864 > N) then
    begin
      F81 := 6;
      F84 := N;
    end
    else
      dep_0085B054;
  end;
end;
end.
