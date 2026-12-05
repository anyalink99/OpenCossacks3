unit XDScriptEditor;
interface
type
TKeys = array[0..255] of Byte;
TX = class(TObject)
  F4: Integer;
  procedure Outer;
end;
const
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The virtual keys that keybd_event sends with KEYEVENTF_EXTENDEDKEY:
    VK_PRIOR..VK_DOWN ($21..$28), VK_INSERT ($2D), VK_DELETE ($2E). }
  ExtendedKeys: set of Byte = [$21..$28, $2D, $2E];
function dep_00408A3C(K: Integer): SmallInt; stdcall;
function dep_00408C4C(Code, MapType: LongWord): LongWord; stdcall;
function dep_00408D8C(var KS: TKeys): LongBool; stdcall;
procedure dep_005A27D0(var KS: TKeys);
implementation
function dep_00408A3C(K: Integer): SmallInt; stdcall; begin Result := 0; end;
function dep_00408C4C(Code, MapType: LongWord): LongWord; stdcall; begin Result := 0; end;
function dep_00408D8C(var KS: TKeys): LongBool; stdcall; begin Result := False; end;
procedure dep_005A27D0(var KS: TKeys); begin end;
procedure TX.Outer;
var Z: Integer;
  procedure dep_005F9B94(Key, Scan: Byte; Flags: Integer);
  begin
    Z := Key;
  end;
  procedure sub_005F9BE0(Key: Byte; Count: Word; Flag: Boolean);
  var Scan: Byte; KS: TKeys; B: Boolean; I: Word;
  begin
    if Key = $90 then
    begin
      B := ByteBool(dep_00408A3C($90) and 1);
      dep_005A27D0(KS);
      if B then
        KS[$90] := KS[$90] and $FE
      else
        KS[$90] := KS[$90] or 1;
      dep_00408D8C(KS);
    end
    else
    begin
      Scan := dep_00408C4C(Key, 0) and $FF;
      for I := 1 to Count do
        if Key in ExtendedKeys then
        begin
          dep_005F9B94(Key, Scan, 1);
          if Flag then dep_005F9B94(Key, Scan, 3);
        end
        else
        begin
          dep_005F9B94(Key, Scan, 0);
          if Flag then dep_005F9B94(Key, Scan, 2);
        end;
    end;
  end;
  procedure sub_005F9CC0(Key: Byte);
  var Scan: Byte;
  begin
    Scan := dep_00408C4C(Key, 0) and $FF;
    if Key in ExtendedKeys then
      dep_005F9B94(Key, Scan, 0)
    else
      dep_005F9B94(Key, Scan, 2);
  end;
begin
  sub_005F9BE0(0, 0, False);
  sub_005F9CC0(0);
end;
end.
