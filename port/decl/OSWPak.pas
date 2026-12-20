unit OSWPak;
{$I oc3.inc}

{ Source revision of TPak.Clear (save-replay-13, pascal-save-state/C3PakFiles.pas, 0x89C664): the pak clear routine in
  the real unit OSWPak as TOSWPak.Clear. The unit's types in their native order: the file table entry
  TOSWPakFileTable (TypeInfo 0x89C024, size 0x20, its name string at 0), the pak collection TOSWPakCollection (VMT
  0x89C098, size 8, parent TObject), the pak file stream TOSWPakFileStream (VMT 0x89C128, size 0x38, parent TStream)
  and the pak TOSWPak (VMT 0x89C1D8, size 0x40, parent TObject; InitTable: the strings at 0x24/0x28 and the table at
  0x38). Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes one number
  before its fields: TOSWPakCollection is `.1`, TOSWPakFileStream `.2`, TOSWPak `.3` and its table `.4` (0x89C16C,
  unit OSWPak), which this body clears.

  Layouts and names: the native constructors (TOSWPakCollection.Create 0x89CD54 creates the fork's
  TPersistentObjectList at 4) and the accepted C3 views of save-replay-13 (C3PakTypes TPakEntry/TPakHeader,
  C3PakFiles TPakCollection/TPakFileStream/TPak), with an F prefix. OSWPersistentClasses is META4's declaration,
  copied unchanged (owner decision V1). The header record has no TypeInfo; its name is invented and does not reach
  the image (owner decision 2026-12-01). The pak's entry count (0x89C6FC, installed by legacy-layer-3, the read
  accessor of the header count) stays a `dep_<VA>` boundary. }

interface

uses
  Classes, OSWPersistentClasses;

type
  TOSWPakFileTable = record
    FileName: string;                         { 00 }
    Reserved: Integer;                        { 04 }
    Offset, Size: Int64;                      { 08 }
    Stream: TStream;                          { 18 }
    Flags: Integer;                           { 1C }
  end;

  TOSWPakHeader = record
    Magic: array[0..3] of Char;               { 00 }
    Mode: Integer;                            { 04 }
    TableOffset, Count: Int64;                { 08 }
  end;

  TOSWPak = class;

  TOSWPakCollection = class(TObject)
    FItems: TPersistentObjectList;            { 04 }
  end;

  TOSWPakFileStream = class(TStream)
    FPak: TOSWPak;                            { 04 }
    FEntry: TOSWPakFileTable;                 { 08 }
    FBacking: TStream;                        { 28 }
    FReserved: Integer;                       { 2C }
    FCursor: Int64;                           { 30 }
  end;

  TOSWPak = class(TObject)
    FOwner: TOSWPakCollection;                { 04 }
    FHeader: TOSWPakHeader;                   { 08 }
    FStream: THandleStream;                   { 20 }
    FFileName, FBasePath: string;             { 24 }
    FPackedMagic: Boolean;                    { 2C }
    FActive: TOSWPakFileStream;               { 30 }
    FNames: TStringList;                      { 34 }
    FTable: array of TOSWPakFileTable;        { 38 }
    FLinearSearch: Boolean;                   { 3C }
    function dep_0089C6FC: Integer;
    procedure Clear;
  end;

implementation

function TOSWPak.dep_0089C6FC: Integer;
begin
  Result := 0;
end;

procedure TOSWPak.Clear;
var
  I: Integer;
begin
  FActive := nil;
  for I := dep_0089C6FC - 1 downto 0 do
    if FTable[I].Stream <> FStream then
      FTable[I].Stream.Free;
  FTable := nil;
  FHeader.Count := 0;
  FHeader.TableOffset := 24;
  FStream.Free;
  FStream := nil;
  if FPackedMagic then
    FHeader.Magic := 'PACZ'
  else
    FHeader.Magic := 'PACK';
  FNames.Clear;
end;

end.
