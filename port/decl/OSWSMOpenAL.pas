unit OSWSMOpenAL;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWSoundFileObjects;

type
  TOggVorbisFileRec = record
    Data: array[0..89] of Double;
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TOSWOGGVorbisFile = class(TOSWSoundFile)
  private
    FStream: TStream; { 10 }
    FFormat: Integer; { 14 }
    FDataOffset: Integer; { 18 }
    FPCMSize: Integer; { 1C }
    FPCMData: Pointer; { 20 }
    FVorbisFile: TOggVorbisFileRec; { 28 }
    FInfo: array[0..7] of Integer; { 2F8 }
    FComments: array[0..3] of Integer; { 318 }
    FStreaming: Boolean; { 328 }
    FField0431: Boolean; { 329 }
    FField0573: Boolean; { 32A }
    FBuffers: array[0..1] of Integer; { 32C }
    FLooping: Boolean; { 334 }
    FFinished: Boolean; { 335 }
  end;


implementation

end.
