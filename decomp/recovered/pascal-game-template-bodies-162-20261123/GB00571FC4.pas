unit GB00571FC4;
interface
type
TX = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: string;
  Pad1: Integer;
  F10: Integer;
  Pad2: array[0..$329-$14-1] of Byte;
  F329: Boolean;
  F32A: Boolean;
  procedure dep_005721CC;
  function dep_0057208C(S: TObject): Boolean;
  function sub_00571FC4(const FileName: string): Boolean;
end;
function dep_0040D1C0(const S: string): string;
function dep_004C32FC(const S: string; Mode: Word; B: Boolean): TObject;
implementation
procedure TX.dep_005721CC; begin end;
function TX.dep_0057208C(S: TObject): Boolean; begin Result := False; end;
function dep_0040D1C0(const S: string): string; begin Result := ''; end;
function dep_004C32FC(const S: string; Mode: Word; B: Boolean): TObject; begin Result := nil; end;
function TX.sub_00571FC4(const FileName: string): Boolean;
var Strm: TObject;
begin
  dep_005721CC;
  F8 := dep_0040D1C0(FileName);
  Strm := dep_004C32FC(FileName, 0, F329);
  try
    Result := dep_0057208C(Strm);
  finally
    if F10 = 0 then Strm.Free else F32A := True;
  end;
end;
end.
