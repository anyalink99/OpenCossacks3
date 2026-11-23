unit GB006D80A0;
{$G+}
interface
uses GC006D80A0;
type
TV006D80A0 = class;
TW006D80A0_1 = class;
TW006D80A0_2 = class;
TW006D80A0_3 = class;
TV006D80A0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  procedure dep_004CC978(P0: TObject);
  procedure sub_006D80A0(A: TW006D80A0_1);
end;
TW006D80A0_1 = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042955C: Integer;
end;
TW006D80A0_2 = class(TObject)

end;
TW006D80A0_3 = class(TObject)
  Pad0: array[0..231] of Byte;
  FEC: Integer;
end;
function dep_007101F0(P0: TObject): TW006D80A0_3;
implementation
var
  dep_008FA508: TW006D80A0_2 absolute GC006D80A0.dep_008FA508;
procedure TV006D80A0.dep_004CC978(P0: TObject);
begin end;
function TW006D80A0_1.dep_0042A020: Integer;
begin Result := 0; end;
function TW006D80A0_1.dep_0042955C: Integer;
begin Result := 0; end;
function dep_007101F0(P0: TObject): TW006D80A0_3;
begin Result := nil; end;
procedure TV006D80A0.sub_006D80A0(A: TW006D80A0_1);
begin
  dep_004CC978(A);
  A.dep_0042A020;
  F14 := A.dep_0042A020;
  F18 := A.dep_0042955C;
  if F10 <> 0 then Exit;
  if Pointer(dep_008FA508) = nil then Exit;
  F10 := dep_007101F0(dep_008FA508).FEC;
end;
end.
