unit XHash;
{$I oc3.inc}

{ Classes of the native unit XHash declared by the twentieth class witness route (class-metadata-witness-20, META14).
  TXHash: the PACKAGEINFO unit XHash of its name (segment _Unit322, no other unit evidence); TXHash128 and
  TXHashMessageDigest: segment mates of TXHash.
  The unit name is the PACKAGEINFO unit of the class name (extension of Q-ANONJ2-1). Only the layout is
  described (TXHashMessageDigest4: the Indy 9 field names); the methods stay native. }

interface

uses Classes;

type
  { Twenty-first route (class-metadata-witness-21, META15): TXReadMemoryStream, a segment mate of TXHash in segment
    _Unit322 (PACKAGEINFO segment unit); no own fields (InstanceSize of TCustomMemoryStream). }
  TXReadMemoryStream = class(TCustomMemoryStream);
  TXHash = class(TObject);
  TXHash128 = class(TXHash);
  TXHashMessageDigest = class(TXHash128);

  { Fourth batch (META14): the MD4 / MD5 classes with the Indy 9 IdHash / IdHashMessageDigest types and field names. }
  T4x4LongWordRecord = array[0..3] of LongWord;
  T16x4LongWordRecord = array[0..15] of LongWord;

  TXHashMessageDigest4 = class(TXHashMessageDigest)
  private
    FBuffer: T4x4LongWordRecord;                 { 04 }
    FCBuffer: T16x4LongWordRecord;               { 14 }
  end;

  TXHashMessageDigest5 = class(TXHashMessageDigest4);

implementation

end.
