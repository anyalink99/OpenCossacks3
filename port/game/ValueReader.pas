unit ValueReader;
{$I oc3.inc}

{ Helpers of the unnamed native unit at 0x008467EC..0x00848587 (unit name invented): file-name helpers, length-
  prefixed string/integer stream I/O, enumeration <-> text tables, ballistic angle/speed, convex outline of a circle
  set, '#vendor_' preprocessing of shader sources and small packing helpers. Translated from this repository's
  decomp/ recovery and the game binary. Routines without a real name are exported as Sub_<VA>. }

interface

uses Classes, OSWVectorTypes, OSWVectorLists;

var
  G008FA7E8: Single = 9.8;    { gravity used by ArrowSpeedFromAngle (0x008FA7E8) }
  G008FA7EC: WideString;      { word delimiters, set by the initialization (0x008FA7EC) }

function Sub_008467EC(const FileName: AnsiString): AnsiString;
function Sub_00846810(const FileName: AnsiString): AnsiString;
procedure Sub_00846868(const BaseFile, FileName: AnsiString; var S: AnsiString);
procedure Sub_00846924(const FileName: AnsiString; var S: AnsiString);
function Sub_008469A4: Byte; overload;
{ the same routine as callers pass it a file name in EAX (ignored; always True) }
function Sub_008469A4(const FileName: AnsiString): Boolean; overload;
procedure Sub_008469A8(Stream: TStream);
function ReadValueText(Stream: TStream): AnsiString;
function ReadNativeString(Stream: TStream): AnsiString; overload;
procedure ReadNativeString(Stream: TStream; out S: AnsiString); overload;
procedure WriteNativeString(Stream: TStream; Value: AnsiString);
procedure Sub_00846AFC(Stream: TStream; var S: WideString); overload;
function Sub_00846AFC(Stream: TStream): WideString; overload;
function FindNativeSection(Stream: TStream; Name: AnsiString; AdvanceOnMatch: Boolean): Boolean;
function ReadStreamInteger(Stream: TStream): Integer;
procedure WriteInteger(Stream: TStream; Value: Integer);
function SkipNativeSection(Stream: TStream; Name: AnsiString): Boolean;
function PlayerControlModeName(Mode: Byte): AnsiString;
function Sub_00846DE4(const S: AnsiString): Byte;
function AnimationModeName(Mode: Byte): AnsiString;
function Sub_00846E3C(const S: AnsiString): Byte;
function AnimationCyclesModeName(Mode: Byte): AnsiString;
function Sub_00846E94(const S: AnsiString): Byte;
function VerticalAlignmentName(Mode: Byte): AnsiString;
function Sub_00846EEC(const S: AnsiString): Byte;
function HorizontalAlignmentName(Mode: Byte): AnsiString;
function Sub_00846F24(const S: AnsiString): Byte;
function PickingModeName(Mode: Byte): AnsiString;
function Sub_00846F5C(const S: AnsiString): Byte;
function Sub_00846F74(Mode: Byte): AnsiString;
function Sub_00846F94(const S: AnsiString): Byte;
function Sub_00846FCC(Mode: Byte): AnsiString;
function Sub_00846FEC(const S: AnsiString): Byte;
function Sub_00847024(Mode: Byte): AnsiString;
function Sub_00847044(const S: AnsiString): Byte;
function MovementModeName(Mode: Byte): AnsiString;
function Sub_0084709C(const S: AnsiString): Byte;
function Sub_008470D4(const S: AnsiString): Byte;
function Sub_0084710C(const S: AnsiString): Byte;
function GridFormatName(Mode: Byte): AnsiString;
function RelativePositionName(Mode: Byte): AnsiString;
function RelativeQuarterName(Mode: Byte): AnsiString;
function Sub_008471A4(const S: AnsiString): Byte;
function Sub_008471DC(Mode: Byte): AnsiString;
function Sub_008471FC(const S: AnsiString): Byte;
function Sub_00847234(Mode: Byte): AnsiString;
function Sub_00847254(const S: AnsiString): Byte;
function Sub_0084728C(Mode: Byte): AnsiString;
function Sub_008472AC(const S: AnsiString): Byte;
function Sub_008472C4(Mode: Byte): AnsiString;
function Sub_008472E4(const S: AnsiString): Byte;
function Sub_008472FC(const S: AnsiString): Byte;
function LaunchAngle(const First, Last: TAffineVector; Speed: Single): Single;
function ArrowSpeedFromAngle(const A, B: TAffineVector; Angle: Single): Single;
procedure Sub_0084757C(Points: TAffineVectorList; var Outline: TAffineVectorList);
function Sub_00847E88(List: TStrings; const S: AnsiString; AFrom, ATo: Integer): Integer;
function Sub_00847F38(List: TStrings; const S1, S2, S3: AnsiString; AFrom, ATo: Integer;
  var P1, P2, P3: Integer): Boolean;
function Sub_00847FD0(const Line, Separator, Prefix: AnsiString): AnsiString;
function Sub_00848078(const Line, Separator, Prefix: AnsiString): Boolean;
procedure Sub_00848180(List: TStrings; AFrom, ATo: Integer; const S: AnsiString);
procedure Sub_00848200(List: TStrings; Index: Integer; const S: AnsiString);
procedure Sub_00848270(List: TStrings);
procedure Sub_00848410(var S: AnsiString);
function Sub_00848484(const S: AnsiString): Boolean;
function MakeInt64(Hi, Lo: Integer): Int64;
procedure Sub_008484D0(var A, B: Single; X, Y: Single);
function PackWordsTail(A, B: SmallInt): Integer;
function UnpackWord(Value: Integer; Index: Integer): SmallInt;
function PackFlagsTail(A, B: Byte): SmallInt;
function UnpackFlag(Value: SmallInt; Index: Integer): Byte;

{ Sub_<VA> names of the routines above that carry a recovered name }
function Sub_008469D8(Stream: TStream): AnsiString; inline;
function Sub_00846A44(Stream: TStream): AnsiString; inline;
procedure Sub_00846A88(Stream: TStream; Value: AnsiString); inline;
function Sub_00846B40(Stream: TStream; Name: AnsiString; AdvanceOnMatch: Boolean): Boolean; inline;
function Sub_00846C08(Stream: TStream): Integer; inline;
procedure Sub_00846C28(Stream: TStream; Value: Integer); inline;
function Sub_00846C40(Stream: TStream; Name: AnsiString): Boolean; inline;
function Sub_00846DC4(Mode: Byte): AnsiString; inline;
function Sub_00846E1C(Mode: Byte): AnsiString; inline;
function Sub_00846E74(Mode: Byte): AnsiString; inline;
function Sub_00846ECC(Mode: Byte): AnsiString; inline;
function Sub_00846F04(Mode: Byte): AnsiString; inline;
function Sub_00846F3C(Mode: Byte): AnsiString; inline;
function Sub_0084707C(Mode: Byte): AnsiString; inline;
function Sub_00847144(Mode: Byte): AnsiString; inline;
function Sub_00847164(Mode: Byte): AnsiString; inline;
function Sub_00847184(Mode: Byte): AnsiString; inline;
function Sub_00847314(const First, Last: TAffineVector; Speed: Single): Single; inline;
function Sub_008474B8(const A, B: TAffineVector; Angle: Single): Single; inline;
function Sub_008484AC(Hi, Lo: Integer): Int64; inline;
function Sub_008484E4(A, B: SmallInt): Integer; inline;
function Sub_008484F8(Value: Integer; Index: Integer): SmallInt; inline;
function Sub_00848508(A, B: Byte): SmallInt; inline;
function Sub_0084851C(Value: SmallInt; Index: Integer): Byte; inline;

implementation

uses D7Compare, SysUtils, Math, Forms, OSWGeometry, OSWSerializer, OSWOpenGL, OSWGui, XMath, XTrigger, XCollisionMask,
  GameUnit352;

type
  TWordPair = array[0..1] of SmallInt;
  TBytePair = array[0..1] of Byte;

{ $008467EC: extension without the dot }
function Sub_008467EC(const FileName: AnsiString): AnsiString;
begin
  Result := ExtractFileExt(FileName);
  Delete(Result, 1, 1);
end;

{ $00846810: file name without the extension }
function Sub_00846810(const FileName: AnsiString): AnsiString;
var
  I: Integer;
begin
  Result := ExtractFileName(FileName);
  for I := Length(Result) downto 1 do
  begin
    if Result[I] in ['/', ':', '\'] then
      Exit;
    if Result[I] = '.' then
    begin
      Delete(Result, I, Length(Result));
      Exit;
    end;
  end;
end;

{ $00846868: FileName relative to the directory of BaseFile, prefixed with '.\' }
procedure Sub_00846868(const BaseFile, FileName: AnsiString; var S: AnsiString);
var
  T: AnsiString;
begin
  S := FileName;
  T := ExtractFilePath(BaseFile);
  if Pos(T, S) = 1 then
    Delete(S, 1, Length(T));
  if (Pos('.\', S) <> 1) and (Pos(':\', S) = 0) then
    S := '.\' + S;
end;

{ $00846924 }
procedure Sub_00846924(const FileName: AnsiString; var S: AnsiString);
begin
  if IsLibrary then
    Sub_00846868(ParamStr(0), FileName, S)
  else
    Sub_00846868(Application.ExeName, FileName, S);
end;

{ $008469A4 }
function Sub_008469A4: Byte;
begin
  Result := 1;
end;

function Sub_008469A4(const FileName: AnsiString): Boolean;
begin
  Result := True;
end;

{ $008469A8: skips a length-prefixed block }
procedure Sub_008469A8(Stream: TStream);
var
  L: Integer;
begin
  if Stream <> nil then
    if Stream.Read(L, 4) = 4 then
      Stream.Seek(Int64(L), soCurrent);
end;

{ $008469D8 }
function ReadValueText(Stream: TStream): AnsiString;
var
  N: Integer;
begin
  Result := '';
  if Stream <> nil then
    if Stream.Read(N, 4) = 4 then
    begin
      N := Sub_004A6CD0(Int64(N), Stream.Size - Stream.Position);
      SetLength(Result, N);
      Stream.Read(Pointer(Result)^, N);
    end;
end;

{ $00846A44 }
function ReadNativeString(Stream: TStream): AnsiString;
var
  N: Integer;
begin
  Result := '';
  if Stream <> nil then
    if Stream.Read(N, 4) = 4 then
    begin
      SetLength(Result, N);
      Stream.Read(Pointer(Result)^, N);
    end;
end;

procedure ReadNativeString(Stream: TStream; out S: AnsiString);
begin
  S := ReadNativeString(Stream);
end;

{ $00846A88 }
procedure WriteNativeString(Stream: TStream; Value: AnsiString);
var
  N: Integer;
begin
  if Stream <> nil then
  begin
    N := Length(Value);
    Stream.Write(N, 4);
    Stream.Write(Pointer(Value)^, N);
  end;
end;

{ $00846AFC: length (in characters) + UTF-16 data }
procedure Sub_00846AFC(Stream: TStream; var S: WideString);
var
  L: Integer;
begin
  S := '';
  if Stream <> nil then
    if Stream.Read(L, 4) = 4 then
    begin
      SetLength(S, L);
      Stream.Read(Pointer(S)^, L * 2);
    end;
end;

function Sub_00846AFC(Stream: TStream): WideString;
begin
  Sub_00846AFC(Stream, Result);
end;

{ $00846B40 }
function FindNativeSection(Stream: TStream; Name: AnsiString; AdvanceOnMatch: Boolean): Boolean;
var
  Position, Count: Integer;
  Value: AnsiString;
begin
  Result := False;
  Position := Stream.Position;
  Count := 0;
  Stream.Read(Count, 4);
  if Length(Name) = Count then
  begin
    SetLength(Value, Count);
    Stream.Read(Value[1], Count);
    Result := SameText(Value, Name);
  end;
  if not (AdvanceOnMatch and Result) then
    Stream.Position := Position;
end;

{ $00846C08 }
function ReadStreamInteger(Stream: TStream): Integer;
begin
  if Stream <> nil then
    Stream.Read(Result, 4)
  else
    Result := 0;
end;

{ $00846C28 }
procedure WriteInteger(Stream: TStream; Value: Integer);
begin
  if Stream <> nil then
    Stream.Write(Value, 4);
end;

{ $00846C40: scans forward byte by byte for a length-prefixed marker }
function SkipNativeSection(Stream: TStream; Name: AnsiString): Boolean;
var
  Count, Position, ReadCount, MarkerLength: Integer;
  Value: AnsiString;
begin
  Result := False;
  MarkerLength := Length(Name);
  if Stream <> nil then
    while Stream.Position < Stream.Size do
    begin
      Stream.Read(Count, 4);
      if MarkerLength = Count then
      begin
        Position := Stream.Position;
        ReadCount := Min(Int64(MarkerLength), Stream.Size - Stream.Position);
        SetLength(Value, ReadCount);
        Stream.Read(Pointer(Value)^, ReadCount);
        if LowerCase(Name) = LowerCase(Value) then
        begin
          Result := True;
          Break;
        end;
        Stream.Position := Position - 4 + 1;
      end
      else if Stream.Position < Stream.Size then
        Stream.Position := Stream.Position - 4 + 1;
    end;
end;

{ Enumeration names. The tables are typed constants of their owner units (0x008F5Dxx: GameUnit352,
  0x008FACxx: OSWGui/XTrigger, 0x008FA820: XCollisionMask). }

{ $00846DC4 }
function PlayerControlModeName(Mode: Byte): AnsiString;
begin
  Result := G008F5D38[Mode];
end;

{ $00846DE4 }
function Sub_00846DE4(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 2 do
    if SameText(S, G008F5D38[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $00846E1C }
function AnimationModeName(Mode: Byte): AnsiString;
begin
  Result := G008F5D44[Mode];
end;

{ $00846E3C }
function Sub_00846E3C(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 6 do
    if SameText(S, G008F5D44[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $00846E74 }
function AnimationCyclesModeName(Mode: Byte): AnsiString;
begin
  Result := G008F5D60[Mode];
end;

{ $00846E94 }
function Sub_00846E94(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 2 do
    if SameText(S, G008F5D60[I]) then
    begin
      Result := I;
      Exit;
    end;
end;

{ $00846ECC }
function VerticalAlignmentName(Mode: Byte): AnsiString;
begin
  Result := cOSWVAlignNames[Mode];
end;

{ $00846EEC }
function Sub_00846EEC(const S: AnsiString): Byte;
begin
  Result := Sub_00895358(cOSWVAlignNames, S, 0);
end;

{ $00846F04 }
function HorizontalAlignmentName(Mode: Byte): AnsiString;
begin
  Result := cOSWHAlignNames[Mode];
end;

{ $00846F24 }
function Sub_00846F24(const S: AnsiString): Byte;
begin
  Result := Sub_00895358(cOSWHAlignNames, S, 0);
end;

{ $00846F3C }
function PickingModeName(Mode: Byte): AnsiString;
begin
  Result := G008F5E6C[Mode];
end;

{ $00846F5C }
function Sub_00846F5C(const S: AnsiString): Byte;
begin
  Result := Sub_00895358(G008F5E6C, S, 1);
end;

{ $00846F74 }
function Sub_00846F74(Mode: Byte): AnsiString;
begin
  Result := G008F5D20[Mode];
end;

{ $00846F94 }
function Sub_00846F94(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 1 do
    if SameText(S, G008F5D20[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $00846FCC }
function Sub_00846FCC(Mode: Byte): AnsiString;
begin
  Result := G008F5D28[Mode];
end;

{ $00846FEC }
function Sub_00846FEC(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 1 do
    if SameText(S, G008F5D28[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $00847024 }
function Sub_00847024(Mode: Byte): AnsiString;
begin
  Result := G008F5D30[Mode];
end;

{ $00847044 }
function Sub_00847044(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 1 do
    if SameText(S, G008F5D30[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $0084707C }
function MovementModeName(Mode: Byte): AnsiString;
begin
  Result := G008F5D6C[Mode];
end;

{ $0084709C }
function Sub_0084709C(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 5 do
    if SameText(S, G008F5D6C[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $008470D4 }
function Sub_008470D4(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 3 do
    if SameText(S, G008F5D84[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $0084710C }
function Sub_0084710C(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 4 do
    if SameText(S, G008F5D94[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $00847144 }
function GridFormatName(Mode: Byte): AnsiString;
begin
  Result := G008F5D94[Mode];
end;

{ $00847164 }
function RelativePositionName(Mode: Byte): AnsiString;
begin
  Result := G008F5DA8[Mode];
end;

{ $00847184 }
function RelativeQuarterName(Mode: Byte): AnsiString;
begin
  Result := G008F5DB4[Mode];
end;

{ $008471A4 }
function Sub_008471A4(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 3 do
    if SameText(S, G008F5DB4[I]) then
    begin
      Result := I;
      Exit;
    end;
end;

{ $008471DC }
function Sub_008471DC(Mode: Byte): AnsiString;
begin
  Result := G008F5DC4[Mode];
end;

{ $008471FC }
function Sub_008471FC(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 1 do
    if SameText(S, G008F5DC4[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ $00847234 }
function Sub_00847234(Mode: Byte): AnsiString;
begin
  Result := G008F5DCC[Mode];
end;

{ $00847254 }
function Sub_00847254(const S: AnsiString): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 3 do
    if SameText(S, G008F5DCC[I]) then
    begin
      Result := I;
      Exit;
    end;
end;

{ $0084728C }
function Sub_0084728C(Mode: Byte): AnsiString;
begin
  Result := G008FACA8[Mode];
end;

{ $008472AC }
function Sub_008472AC(const S: AnsiString): Byte;
begin
  Result := Sub_00895358(G008FACA8, S, 0);
end;

{ $008472C4 }
function Sub_008472C4(Mode: Byte): AnsiString;
begin
  Result := G008FACA4[Mode];
end;

{ $008472E4 }
function Sub_008472E4(const S: AnsiString): Byte;
begin
  Result := Sub_00895358(G008FACA4, S, 0);
end;

{ $008472FC }
function Sub_008472FC(const S: AnsiString): Byte;
begin
  Result := Sub_00895358(G008FA820, S, 0);
end;

{ $00847314: launch angle (degrees) to reach Last from First with the given speed; XMath gravity 0x008F5CC8 }
function LaunchAngle(const First, Last: TAffineVector; Speed: Single): Single;
var
  Delta: TAffineVector;
  Distance, F, G, H, Discriminant: Single;
begin
  Delta := Sub_004A2504(First, Last);
  Delta[1] := 0;
  Distance := Sub_004A31FC(Delta);
  if (Distance < 0) or (Distance > 0) then  { 847349 }
  begin
    F := Speed / 2;
    G := (Last[1] - First[1]) * Speed / 2 / Distance;
    H := (Last[1] - First[1]) * Speed / 2 / Distance + G008F5CC8 * Distance / 2 / Speed;
    Discriminant := G * G * H * H - (F * F + G * G) * (H * H - F * F);
    if Discriminant > 0 then
    begin
      Result := Sub_004A64F4(Sub_004A67B8(Sub_004A6E64((Sqrt(Discriminant) + (-G) * H) / (F * F + G * G), -1, 1)) / 2);
      if Abs(F * Sin(Sub_004A64E4(Result) * 2) - (G * Cos(Sub_004A64E4(Result) * 2) + H)) > 0.01 then
        Result := -Result;
    end
    else
      Result := 45;
  end
  else
    Result := 90;
end;

{ $008474B8: launch speed for the given angle (degrees) }
function ArrowSpeedFromAngle(const A, B: TAffineVector; Angle: Single): Single;
var
  Distance, Height, Radians: Single;
begin
  Distance := Sub_005103E0(A, B);
  Height := B[1] - A[1];
  Radians := Angle / 180 * Pi;
  Result := G008FA7E8 * Distance * Distance / ((Sub_004A6924(Radians) * Distance - Height) * 2 * Cos(Radians) * Cos(Radians));
  if Result > 0 then
    Result := Sqrt(Result)
  else
    Result := 50;
end;

{ $0084757C: outline (arc pairs) of a set of circles (X, Y = centre, Z = radius). Outline receives pairs
  (centre, (start angle, end angle, 0)). }
procedure Sub_0084757C(Points: TAffineVectorList; var Outline: TAffineVectorList);
var
  Ok, F1, F2: Boolean;
  X1, Y1, X2, Y2: Single;
  A1, A2, A3: Single;
  L1: TSingleList;
  L2: TIntegerList;
  V: TAffineVector;
  I, J, K: Integer;
begin
  Outline.Sub_004A96C4;
  for I := Points.Count - 1 downto 0 do
    for J := Points.Count - 1 downto 0 do
      if I <> J then
        if Sub_005109DC(Points.Sub_004A9D98(J)[0], Points.Sub_004A9D98(J)[1], Points.Sub_004A9D98(J)[2],
          Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2]) then
          Points.Sub_004A96E8(I);
  for I := Points.Count - 1 downto 0 do
  begin
    Ok := True;
    for J := Points.Count - 1 downto 0 do
      if I <> J then
        if Sub_0051098C(Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2],
          Points.Sub_004A9D98(J)[0], Points.Sub_004A9D98(J)[1], Points.Sub_004A9D98(J)[2]) then
        begin
          Ok := False;
          Break;
        end;
    if Ok then
    begin
      Outline.Sub_004A9D04(Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2]);
      Outline.Sub_004A9D04(0, 2 * Pi, 0);
      Points.Sub_004A96E8(I);
    end;
  end;
  L1 := TSingleList.Create;
  L2 := TIntegerList.Create;
  for I := 0 to Points.Count - 1 do
  begin
    L1.Sub_004A96C4;
    L2.Sub_004A96C4;
    for J := 0 to Points.Count - 1 do
      if I <> J then
        if Sub_0051098C(Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2],
          Points.Sub_004A9D98(J)[0], Points.Sub_004A9D98(J)[1], Points.Sub_004A9D98(J)[2]) then
        begin
          Sub_00510718(X1, Y1, X2, Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2],
            Points.Sub_004A9D98(J)[0], Points.Sub_004A9D98(J)[1], Points.Sub_004A9D98(J)[2], Y2);
          F1 := False;
          F2 := False;
          for K := 0 to Points.Count - 1 do
            if (K <> J) and (K <> I) then
            begin
              if Sub_00510A18(Points.Sub_004A9D98(K)[0], Points.Sub_004A9D98(K)[1], Points.Sub_004A9D98(K)[2], X1, Y1) then
                F1 := True;
              if Sub_00510A18(Points.Sub_004A9D98(K)[0], Points.Sub_004A9D98(K)[1], Points.Sub_004A9D98(K)[2], X2, Y2) then
                F2 := True;
            end;
          if not F1 then
          begin
            Sub_004A22F4(V, X1 - Points.Sub_004A9D98(I)[0], Y1 - Points.Sub_004A9D98(I)[1], 0);
            Sub_004A328C(V);
            A1 := Sub_0050DBF0(V[1], V[0]);
            if A1 < 0 then
              A1 := A1 + 2 * Pi;
            L1.Sub_004AA7AC(A1);
            L2.Sub_004AA56C(J);
          end;
          if not F2 then
          begin
            Sub_004A22F4(V, X2 - Points.Sub_004A9D98(I)[0], Y2 - Points.Sub_004A9D98(I)[1], 0);
            Sub_004A328C(V);
            A2 := Sub_0050DBF0(V[1], V[0]);
            if A2 < 0 then
              A2 := A2 + 2 * Pi;
            L1.Sub_004AA7AC(A2);
            L2.Sub_004AA56C(J);
          end;
        end;
    if L1.Count > 0 then
    begin
      for J := 0 to L1.Count - 1 do
        for K := L1.Count - 1 downto J + 1 do
          if L1.Sub_004AA7E0(K - 1) > L1.Sub_004AA7E0(K) then
          begin
            L1.Sub_004A9770(K, K - 1);
            L2.Sub_004A9770(K, K - 1);
          end;
      A1 := L1.Sub_004AA7E0(0);
      A2 := L1.Sub_004AA7E0(1);
      Sub_004A22F4(V, Points.Sub_004A9D98(L2.Sub_004AA618(0))[0] - Points.Sub_004A9D98(I)[0],
        Points.Sub_004A9D98(L2.Sub_004AA618(0))[1] - Points.Sub_004A9D98(I)[1], 0);
      Sub_004A328C(V);
      A3 := Sub_0050DBF0(V[1], V[0]);
      if A3 < 0 then
        A3 := A3 + 2 * Pi;
      if Sub_004A6B30(A3, A1, A2) then
      begin
        for J := 0 to L1.Count div 2 - 2 do
        begin
          Outline.Sub_004A9D04(Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2]);
          Outline.Sub_004A9D04(L1.Sub_004AA7E0(J * 2 + 1), L1.Sub_004AA7E0(J * 2 + 2), 0);
        end;
        Outline.Sub_004A9D04(Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2]);
        Outline.Sub_004A9D04(L1.Sub_004AA7E0(L1.Count - 1), L1.Sub_004AA7E0(0), 0);
      end
      else
        for J := 0 to L1.Count div 2 - 1 do
        begin
          Outline.Sub_004A9D04(Points.Sub_004A9D98(I)[0], Points.Sub_004A9D98(I)[1], Points.Sub_004A9D98(I)[2]);
          Outline.Sub_004A9D04(L1.Sub_004AA7E0(J * 2), L1.Sub_004AA7E0(J * 2 + 1), 0);
        end;
    end;
  end;
  L1.Free;
  L2.Free;
end;

{ $00847E88: first line in [AFrom..ATo] that starts with S (case-insensitive, trimmed) }
function Sub_00847E88(List: TStrings; const S: AnsiString; AFrom, ATo: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := AFrom to ATo do
    if Pos(LowerCase(S), Trim(LowerCase(List[I]))) = 1 then
    begin
      Result := I;
      Break;
    end;
end;

{ $00847F38: finds a S1 .. S2 block, P3 = optional S3 inside it }
function Sub_00847F38(List: TStrings; const S1, S2, S3: AnsiString; AFrom, ATo: Integer;
  var P1, P2, P3: Integer): Boolean;
begin
  P1 := Sub_00847E88(List, S1, AFrom, ATo);
  if P1 <> -1 then
  begin
    P2 := Sub_00847E88(List, S2, P1, ATo);
    if P2 = -1 then
      P1 := -1;
  end
  else
    P2 := -1;
  Result := (P1 >= 0) and (P2 >= 0);
  if Result then
    P3 := Sub_00847E88(List, S3, P1, P2)
  else
    P3 := -1;
end;

{ $00847FD0 }
function Sub_00847FD0(const Line, Separator, Prefix: AnsiString): AnsiString;
var
  S: AnsiString;
  P: Integer;
begin
  S := Trim(Line);
  P := Pos(Separator, S);
  if (Pos(Prefix, S) = 1) and (P > 1) then
    Result := Trim(Copy(S, P, Length(S) - P + 1))
  else
    Result := '';
end;

{ $00848078: '#vendor_ifdef <vendor>' matches the OpenGL vendor }
function Sub_00848078(const Line, Separator, Prefix: AnsiString): Boolean;
var
  L: AnsiString;
begin
  L := Sub_00847FD0(Line, Separator, Prefix);
  if SameText(L, 'NVidia') and (Ord(Sub_004B004C) = 2) then
    Result := True
  else if SameText(L, 'ATI') and (Ord(Sub_004B004C) = 1) then
    Result := True
  else if SameText(L, 'Intel') and (Ord(Sub_004B004C) = 3) then
    Result := True
  else if SameText(L, 'VMWare') and (Ord(Sub_004B004C) = 4) then
    Result := True
  else
    Result := False;
end;

{ $00848180: prefixes lines AFrom..ATo with S }
procedure Sub_00848180(List: TStrings; AFrom, ATo: Integer; const S: AnsiString);
var
  I: Integer;
begin
  for I := AFrom to ATo do
    List[I] := S + List[I];
end;

{ $00848200 }
procedure Sub_00848200(List: TStrings; Index: Integer; const S: AnsiString);
begin
  List[Index] := S + List[Index];
end;

{ $00848270: comments out the inactive branches of '#vendor_ifdef/else/endif' blocks }
procedure Sub_00848270(List: TStrings);
var
  N, IfLine, EndLine, ElseLine, K: Integer;
begin
  K := 0;
  N := List.Count - 1;
  while Sub_00847F38(List, '#vendor_ifdef', '#vendor_endif', '#vendor_else', K, N, IfLine, EndLine, ElseLine) do
  begin
    if Sub_00848078(List[IfLine], ' ', '#vendor_') then
    begin
      if ElseLine = -1 then
      begin
        Sub_00848200(List, IfLine, '//');
        Sub_00848200(List, EndLine, '//');
      end
      else
      begin
        Sub_00848200(List, IfLine, '//');
        Sub_00848180(List, ElseLine, EndLine, '//');
      end;
    end
    else
    begin
      if ElseLine = -1 then
        Sub_00848180(List, IfLine, EndLine, '//')
      else
      begin
        Sub_00848180(List, IfLine, ElseLine, '//');
        Sub_00848200(List, EndLine, '//');
      end;
    end;
    K := EndLine + 1;
  end;
end;

{ $00848410 }
procedure Sub_00848410(var S: AnsiString);
var
  L: TStringList;
begin
  L := TStringList.Create;
  L.Text := S;
  Sub_00848270(L);
  S := L.Text;
  L.Free;
end;

{ $00848484: only decimal digits }
function Sub_00848484(const S: AnsiString): Boolean;
var
  P: PAnsiChar;
begin
  Result := False;
  P := PAnsiChar(S);
  while P^ <> #0 do
  begin
    if not (P^ in ['0'..'9']) then
      Exit;
    Inc(P);
  end;
  Result := True;
end;

{ $008484AC }
function MakeInt64(Hi, Lo: Integer): Int64;
var
  R: Int64;
begin
  Int64Rec(R).Hi := Hi;
  Int64Rec(R).Lo := Lo;
  Result := R;
end;

{ $008484D0 }
procedure Sub_008484D0(var A, B: Single; X, Y: Single);
begin
  A := X;
  B := Y;
end;

{ $008484E4 }
function PackWordsTail(A, B: SmallInt): Integer;
begin
  TWordPair(Result)[0] := A;
  TWordPair(Result)[1] := B;
end;

{ $008484F8 }
function UnpackWord(Value: Integer; Index: Integer): SmallInt;
begin
  Result := TWordPair(Value)[Index];
end;

{ $00848508 }
function PackFlagsTail(A, B: Byte): SmallInt;
begin
  TBytePair(Result)[0] := A;
  TBytePair(Result)[1] := B;
end;

{ $0084851C }
function UnpackFlag(Value: SmallInt; Index: Integer): Byte;
begin
  Result := TBytePair(Value)[Index];
end;

{ Sub_<VA> names }
function Sub_008469D8(Stream: TStream): AnsiString; begin Result := ReadValueText(Stream); end;
function Sub_00846A44(Stream: TStream): AnsiString; begin Result := ReadNativeString(Stream); end;
procedure Sub_00846A88(Stream: TStream; Value: AnsiString); begin WriteNativeString(Stream, Value); end;
function Sub_00846B40(Stream: TStream; Name: AnsiString; AdvanceOnMatch: Boolean): Boolean;
begin Result := FindNativeSection(Stream, Name, AdvanceOnMatch); end;
function Sub_00846C08(Stream: TStream): Integer; begin Result := ReadStreamInteger(Stream); end;
procedure Sub_00846C28(Stream: TStream; Value: Integer); begin WriteInteger(Stream, Value); end;
function Sub_00846C40(Stream: TStream; Name: AnsiString): Boolean; begin Result := SkipNativeSection(Stream, Name); end;
function Sub_00846DC4(Mode: Byte): AnsiString; begin Result := PlayerControlModeName(Mode); end;
function Sub_00846E1C(Mode: Byte): AnsiString; begin Result := AnimationModeName(Mode); end;
function Sub_00846E74(Mode: Byte): AnsiString; begin Result := AnimationCyclesModeName(Mode); end;
function Sub_00846ECC(Mode: Byte): AnsiString; begin Result := VerticalAlignmentName(Mode); end;
function Sub_00846F04(Mode: Byte): AnsiString; begin Result := HorizontalAlignmentName(Mode); end;
function Sub_00846F3C(Mode: Byte): AnsiString; begin Result := PickingModeName(Mode); end;
function Sub_0084707C(Mode: Byte): AnsiString; begin Result := MovementModeName(Mode); end;
function Sub_00847144(Mode: Byte): AnsiString; begin Result := GridFormatName(Mode); end;
function Sub_00847164(Mode: Byte): AnsiString; begin Result := RelativePositionName(Mode); end;
function Sub_00847184(Mode: Byte): AnsiString; begin Result := RelativeQuarterName(Mode); end;
function Sub_00847314(const First, Last: TAffineVector; Speed: Single): Single;
begin Result := LaunchAngle(First, Last, Speed); end;
function Sub_008474B8(const A, B: TAffineVector; Angle: Single): Single;
begin Result := ArrowSpeedFromAngle(A, B, Angle); end;
function Sub_008484AC(Hi, Lo: Integer): Int64; begin Result := MakeInt64(Hi, Lo); end;
function Sub_008484E4(A, B: SmallInt): Integer; begin Result := PackWordsTail(A, B); end;
function Sub_008484F8(Value: Integer; Index: Integer): SmallInt; begin Result := UnpackWord(Value, Index); end;
function Sub_00848508(A, B: Byte): SmallInt; begin Result := PackFlagsTail(A, B); end;
function Sub_0084851C(Value: SmallInt; Index: Integer): Byte; begin Result := UnpackFlag(Value, Index); end;

initialization
  { $00848574: the WideString typed constant at 0x008FA7EC }
  G008FA7EC := ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&';

end.
