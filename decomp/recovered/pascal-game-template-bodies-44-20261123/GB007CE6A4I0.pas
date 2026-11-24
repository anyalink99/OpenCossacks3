unit GB007CE6A4I0;
{$G+}
interface
uses GC007CE6A4;
type
TV007CE6A4 = class;
TW007CE6A4_1 = class;
TW007CE6A4_2 = class;
TW007CE6A4_3 = class;
TW007CE6A4_4 = class;
TV007CE6A4 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007CE6A4_1;
  procedure sub_007CE6A4;
end;
TW007CE6A4_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
end;
TW007CE6A4_2 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TW007CE6A4_3;
end;
TW007CE6A4_3 = class(TObject)
  procedure dep_00815868;
end;
TW007CE6A4_4 = class(TObject)

end;
function dep_007101F8(P0: TObject; P1: Single; P2: Single): TW007CE6A4_2;
implementation
var
  dep_008FA508: TW007CE6A4_4 absolute GC007CE6A4.dep_008FA508;
procedure TW007CE6A4_3.dep_00815868;
begin end;
function dep_007101F8(P0: TObject; P1: Single; P2: Single): TW007CE6A4_2;
begin Result := nil; end;
procedure TV007CE6A4.sub_007CE6A4;
begin
  dep_007101F8(dep_008FA508, (F44).F1C, (F44).F24).FCC.dep_00815868;
end;
end.
