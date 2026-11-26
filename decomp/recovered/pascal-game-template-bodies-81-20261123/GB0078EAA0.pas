unit GB0078EAA0;
//SYM TX.sub_0078EAA0
interface
type
TQ = class(TObject) function dep_00872DBC: Single; end;
TX = class;
TR = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TX;
  procedure dep_00863984;
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TR;
  Pad1: array[0..3] of Byte;
  F2C: Boolean;
  Pad2: array[0..6] of Byte;
  F34: Integer;
  Pad3: array[0..3] of Byte;
  F3C: Single;
  Pad4: array[0..$7F-$40-1] of Byte;
  F7F: Boolean;
  function dep_0078E3DC: TQ;
  procedure sub_0078EAA0(var D: Double);
end;
function dep_004A69FC(S: Single): Single;
function dep_004A698C(S: Single): Integer;
implementation
function TQ.dep_00872DBC: Single; begin Result := 0; end;
procedure TR.dep_00863984; begin end;
function TX.dep_0078E3DC: TQ; begin Result := nil; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_0078EAA0(var D: Double);
var R: Single; N: Integer;
begin
  if F2C then begin
    F3C := F3C + dep_0078E3DC.dep_00872DBC * (D * 1000) / F34;
    if F3C > 1 then begin
      R := dep_004A69FC(F3C);
      if F7F then
        N := 1
      else
        N := dep_004A698C(F3C);
      while N > 0 do begin
        Dec(N);
        F24.F10 := Self;
        F24.dep_00863984;
      end;
      F3C := R;
    end;
  end;
end;
end.
