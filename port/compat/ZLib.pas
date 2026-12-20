unit ZLib;
{$I oc3.inc}

{ Compat: the Delphi 7 ZLib unit (TCompressionStream / TDecompressionStream) on FPC's zstream. Both write and
  read standard zlib streams (RFC 1950), so data stays interchangeable with the original game. }

interface

uses Classes, zstream;

type
  TCompressionLevel = zstream.TCompressionLevel;
  TCustomZlibStream = zstream.TCustomZlibStream;
  TCompressionStream = zstream.TCompressionStream;
  TDecompressionStream = zstream.TDecompressionStream;
  ECompressionError = zstream.ECompressionError;
  EDecompressionError = zstream.EDecompressionError;

const
  clNone = zstream.clnone;
  clFastest = zstream.clfastest;
  clDefault = zstream.cldefault;
  clMax = zstream.clmax;

implementation

end.
