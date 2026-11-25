unit GB0088E7E0;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buf; Count: Integer): Integer; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function Seek(const Offset: Int64; Origin: Byte): Int64; virtual;
end;
TD00410DD4 = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
  constructor dep_00410E10(const Msg: AnsiString; const Args: array of const);
end;
TD00410DD4C = class of TD00410DD4;
THdr = packed record
  F10, F14, F18, F1C, F20, F24: Cardinal;
  Pad28: array[$28..$4B] of Byte;
  F4C: Cardinal;
  F50: Cardinal;
  Pad54: array[$54..$78] of Byte;
  F79: set of 0..7;
end;
PHdr = ^THdr;
THdr2 = packed record
  F10: Cardinal;
  Pad14: array[$14..$17] of Byte;
  F18: Integer;
  Pad1C: array[$1C..$4B] of Byte;
  F4C: Cardinal;
  F50: Cardinal;
end;
TV = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: array[0..3] of Char;
  FH: array[$10..$8B] of Byte;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  procedure sub_0088E7E0(Stream: TS; B: Boolean);
  procedure dep_0088E770;
  function dep_0088EC6C(Size: Integer): Pointer;
end;
var dep_0088D88C: TD00410DD4C;
var dep_008FB058: Byte;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.Read(var Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TS.V4; begin end;
procedure TS.V5; begin end;
function TS.Seek(const Offset: Int64; Origin: Byte): Int64; begin Result := 0; end;
constructor TD00410DD4.dep_00410DD4(const Msg: AnsiString); begin end;
constructor TD00410DD4.dep_00410E10(const Msg: AnsiString; const Args: array of const); begin end;
procedure TV.dep_0088E770; begin end;
function TV.dep_0088EC6C(Size: Integer): Pointer; begin Result := nil; end;
type
THd = packed record
  F0, F4, F8, FC, F10: Integer;
  Pad14: array[$14..$17] of Byte;
  F18: Cardinal;
  Pad1C: array[$1C..$4B] of Byte;
  F4C: Cardinal;
  F50: Cardinal;
  Pad54: array[$54..$68] of Byte;
  F69: set of 0..7;
end;
PHd = ^THd;
procedure TV.sub_0088E7E0(Stream: TS; B: Boolean);
var
  D: Cardinal;
  Size: Integer;
  Skip: Integer;
  H: Integer;
  W: Integer;
  Magic: AnsiString;
  P: PHd;
  Factor: Integer;
begin Factor := Factor;
  if Stream <> nil then begin
    dep_0088E770;
    Stream.Read(FC, $80);
    Magic := FC;
    if Magic <> 'DDS ' then raise dep_0088D88C.dep_00410DD4('Invalid DDS file');
    P := @FH;
    if not (4 in P.F69) then raise dep_0088D88C.dep_00410DD4('Unsupported DDSCAPS settings');
    if P.F4C and 4 > 0 then begin
      case P.F50 of
        $31545844: begin F8 := $83F1; Factor := 2; end;
        $33545844: begin F8 := $83F2; Factor := 4; end;
        $35545844: begin F8 := $83F3; Factor := 4; end;
      else
        raise dep_0088D88C.dep_00410E10('Unsupported compression type: %s', [PChar(@P.F50)]);
      end;
      if P.F10 = 0 then raise dep_0088D88C.dep_00410DD4('Invalid DDS file: dwPitchOrLinearSize is null');
      F94 := P.FC;
      F90 := P.F8;
      F98 := P.F18;
      if F8 = $83F1 then D := 8 else D := 16;
      Skip := 0;
      if not B then begin
        W := F90;
        H := F94;
        case dep_008FB058 of
          1: if (F98 > 1) and (F94 >= 2) and (F90 >= 2) then begin
               Skip := ((H + 3) div 4) * ((W + 3) div 4) * D;
               F94 := F94 div 2;
               F90 := F90 div 2;
               Dec(F98);
             end;
          2: if (F98 > 2) and (F94 >= 4) and (F90 >= 4) then begin
               Skip := ((H + 3) div 4) * ((W + 3) div 4) * D;
               H := H div 2;
               W := W div 2;
               Inc(Skip, ((H + 3) div 4) * ((W + 3) div 4) * D);
               F94 := F94 div 4;
               F90 := F90 div 4;
               Dec(F98, 2);
             end;
        end;
      end;
      if P.F18 > 1 then Size := P.F10 * Factor else Size := P.F10;
      if Skip > 0 then begin
        Stream.Seek(Skip, 1);
        Dec(Size, Skip);
      end;
      Stream.Read(dep_0088EC6C(Size)^, Size);
      if P.F50 = $31545844 then F8C := 3 else F8C := 4;
    end else
      raise dep_0088D88C.dep_00410DD4('dds loader supports the loading of compressed formats DXT1, DXT3 and DXT5');
  end;
end;
end.
