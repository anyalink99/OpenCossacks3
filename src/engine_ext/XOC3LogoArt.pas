unit XOC3LogoArt;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}

interface

uses
  Classes;

{ Returns an in-memory 512x256 32-bit BGRA BMP stream containing the forged
  OpenCossacks3 main menu logo when FileName points to the vanilla
  data\hud\textures\ui\logo_small.bmp texture (leaving mod overrides untouched). }
function TryOpenOC3MainMenuLogoStream(const FileName: AnsiString): TStream;

implementation

uses
  SysUtils, ZStream;

{$I oc3_logo_small.inc}

function IsVanillaMainMenuLogoPath(const FileName: AnsiString): Boolean;
const
  cSuffix = '\data\hud\textures\ui\logo_small.bmp';
  cDirect = 'data\hud\textures\ui\logo_small.bmp';
var
  Norm: AnsiString;
  I, Len, SufLen: Integer;
begin
  Result := False;
  Len := Length(FileName);
  if Len < Length(cDirect) then
    Exit;
  SetLength(Norm, Len);
  for I := 1 to Len do
  begin
    if FileName[I] = '/' then
      Norm[I] := '\'
    else if (FileName[I] >= 'A') and (FileName[I] <= 'Z') then
      Norm[I] := Chr(Ord(FileName[I]) + 32)
    else
      Norm[I] := FileName[I];
  end;
  { Respect total-conversion mods that ship their own logo_small.bmp under mods\ }
  if (Pos('\mods\', Norm) > 0) or (Copy(Norm, 1, 5) = 'mods\') then
    Exit;
  if Norm = cDirect then
  begin
    Result := True;
    Exit;
  end;
  SufLen := Length(cSuffix);
  if (Len >= SufLen) and (Copy(Norm, Len - SufLen + 1, SufLen) = cSuffix) then
    Result := True;
end;

function TryOpenOC3MainMenuLogoStream(const FileName: AnsiString): TStream;
var
  Src: TMemoryStream;
  Decomp: TDecompressionStream;
  Dst: TMemoryStream;
  TotalRead, Chunk: LongInt;
  Ptr: PByte;
begin
  Result := nil;
  if not IsVanillaMainMenuLogoPath(FileName) then
    Exit;
  Src := TMemoryStream.Create;
  try
    Src.WriteBuffer(cOC3LogoSmallZData[0], cOC3LogoSmallZSize);
    Src.Position := 0;
    Decomp := TDecompressionStream.Create(Src);
    try
      Dst := TMemoryStream.Create;
      try
        Dst.Size := cOC3LogoSmallRawSize;
        TotalRead := 0;
        Ptr := PByte(Dst.Memory);
        while TotalRead < cOC3LogoSmallRawSize do
        begin
          Chunk := Decomp.Read((Ptr + TotalRead)^, cOC3LogoSmallRawSize - TotalRead);
          if Chunk <= 0 then
            Break;
          Inc(TotalRead, Chunk);
        end;
        if TotalRead = cOC3LogoSmallRawSize then
        begin
          Dst.Position := 0;
          Result := Dst;
          Dst := nil;
        end;
      finally
        Dst.Free;
      end;
    finally
      Decomp.Free;
    end;
  finally
    Src.Free;
  end;
end;

end.
