unit GB0041486C;
interface
type
TMoveProc = procedure(const Source; var Dest; Count: Integer);
PWord = ^Word;
PInteger = ^Integer;
TBytes = array[0..$37] of Byte;
TBuf = packed record B0: array[0..$0D] of Byte; I0E: Integer; B12: array[$12..$13] of Byte; I14: Integer; B18: array[$18..$1E] of Byte; I1F: Integer; B23: array[$23..$2D] of Byte; I2E: Integer; B32: Byte; I33: Integer; B37: Byte; end;
PBytes = ^TBytes;
var dep_008FF9E4: TMoveProc;
function dep_00408234: Cardinal; stdcall;
function dep_004081CC(H: Cardinal; Addr: Pointer; Size: Cardinal): LongBool; stdcall;
function dep_0040844C(Addr: Pointer; Size, NewProt: Cardinal; OldProt: PCardinal): LongBool; stdcall;
procedure sub_0041486C;
implementation
function dep_00408234: Cardinal; stdcall; begin Result := 0; end;
function dep_004081CC(H: Cardinal; Addr: Pointer; Size: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_0040844C(Addr: Pointer; Size, NewProt: Cardinal; OldProt: PCardinal): LongBool; stdcall; begin Result := False; end;
procedure sub_0041486C;
var Dummy, Old: Cardinal; Buf: TBuf; I, D: Integer; S, T: PBytes;
begin
  dep_0040844C(@Move, $100, $40, @Old);
  if PByte(@Move)^ <> $E9 then
    if PWord(@Move)^ = $25FF then begin
      PByte(@Move)^ := $E9;
      PInteger(Integer(@Move) + 1)^ := Integer(@dep_008FF9E4) - Integer(@Move) - 5;
    end else begin
      dep_008FF9E4(PByte(@dep_008FF9E4)^, Buf, $38);
      D := Integer(@dep_008FF9E4) - Integer(@Move);
      Inc(Buf.I0E, D);
      Inc(Buf.I14, D);
      Inc(Buf.I1F, D);
      Inc(Buf.I2E, D);
      Inc(Buf.I33, D);
      S := @Buf;
      T := @Move;
      for I := 0 to $37 do T^[I] := S^[I];
    end;
  dep_0040844C(@Move, $100, Old, @Dummy);
  dep_004081CC(dep_00408234, @Move, $38);
end;
end.
