unit GB00755F30;
{ Views of round 100's template GB00755F30 for TXPattern.Stand (unit XPattern), kept in this companion unit as in
  round 100: the borrowed classes of other units with their fields at the native offsets and the dep_<VA> stubs of
  their native call targets. The pattern's own classes (TXPattern, TXPatternObject, TXPatternDecal, TXPatternWater)
  and its grid cells are declared in the real unit XPattern; the vectors are OSWVectorTypes' TAffineVector/TVector. }
interface
uses
  OSWVectorTypes;
type
PAffineVector = ^TAffineVector;
PSingle = ^Single;
{$A1}
TD890 = class(TObject)
  procedure dep_00890D00(const V: TAffineVector);
  function dep_00890D28: TAffineVector;
  procedure dep_00890CD0(const V: TVector);
end;
TGC = class(TObject)
  function dep_0082EDCC(X, Y: Integer): Single;
end;
TD10 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TGC;
  Pad1: array[0..7] of Byte;
  FD4: Integer;
  FD8: Integer;
  function dep_00810498(X, Y: Single): Single;
  procedure dep_0080F848(X, Y, Z, W: Integer);
  procedure dep_0080D024;
end;
TO3 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TD890;
  Pad1: array[0..87] of Byte;
  FA0: string;
  procedure dep_0073AB0C(X: Single);
  procedure dep_0073AAC8(X: Single);
end;
TD1824 = class(TObject)
  function dep_0073B8E4: TO3;
end;
TDA0 = class(TObject)
  procedure dep_004EF2C0(const X: string);
end;
TO2 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TD890;
  Pad1: array[0..87] of Byte;
  FA0: TDA0;
  Pad2: array[0..3] of Byte;
  FA8: string;
  Pad3: array[0..11] of Byte;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  Pad4: array[0..11] of Byte;
  FD0: Single;
  FD4: Single;
  FD8: Single;
  Pad5: array[0..51] of Byte;
  F110: Boolean;
  F111: Boolean;
  F112: Boolean;
  F113: Boolean;
  Pad6: array[0..39] of Byte;
  F13C: string;
  F140: string;
  F144: string;
  F148: string;
  procedure dep_0080B234(X: Single);
  procedure dep_0080B24C(X: Single);
  procedure dep_0080B208(const V: TAffineVector);
  procedure dep_0080A294(X: Single);
  procedure dep_0080B264(X: Single);
  procedure dep_004CB434(X: Single);
  procedure dep_0080B0CC;
end;
TD1810 = class(TObject)
  function dep_00710220: Pointer;
end;
TD18 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TD1810;
  Pad1: array[0..15] of Byte;
  F24: TD1824;
end;
TD4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TD10;
  Pad1: array[0..3] of Byte;
  F18: TD18;
end;
TO48 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TD890;
  F48: TD890;
  F4C: TD890;
  F50: TD890;
  function dep_007CA824: Boolean;
  procedure dep_007CA724(B: Boolean);
  procedure dep_007CCA74(X: Single);
end;
TP1 = class(TObject)
  function dep_0078EC3C(A, B: string; const V: TAffineVector; C1, C2, C3, C4, C5, C6, C7: Integer): TO48;
end;
{$A8}
function dep_004A6A5C(X: Single): Integer;
function dep_004A6AA0(X: Single): Integer;
function dep_004A2170(X, Y, Z: Single): TAffineVector;
function dep_004A2188(X, Y, Z: Single): TAffineVector;
function dep_004A2144(X, Y, Z: Single): TAffineVector;
procedure dep_004A3B9C(var V: TAffineVector; A: Single);
function dep_004A3C7C(const V: TAffineVector; A: Single): TAffineVector;
procedure dep_004A35D4(var V: TAffineVector; S: Single);
function dep_004A2504(const A, B: TAffineVector): TAffineVector;
function dep_004A2A60(const A: TAffineVector; const B): TAffineVector;
function dep_004A29D0(const A: TAffineVector; const B): Single;
function dep_004A3308(const V: TAffineVector): TAffineVector;
function dep_004A31FC(const V: TAffineVector): Single;
function dep_0050DBF0(A, B: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A6B30(X, Lo, Hi: Single): Boolean;
function dep_00403A28(A, B: Single): Extended;
function dep_004A2B6C(X: Single): Single;
function dep_004A36CC(const V: TVector; S: Single): TVector;
function dep_004A368C(const V: TAffineVector; S: Single): TAffineVector;
function dep_008CECB0(const S: string): string;
function dep_0080C5D0(P: Pointer): TO2;
implementation
procedure TD890.dep_00890D00(const V: TAffineVector); begin end;
function TD890.dep_00890D28: TAffineVector; begin end;
procedure TD890.dep_00890CD0(const V: TVector); begin end;
function TGC.dep_0082EDCC(X, Y: Integer): Single; begin end;
function TD10.dep_00810498(X, Y: Single): Single; begin end;
procedure TD10.dep_0080F848(X, Y, Z, W: Integer); begin end;
procedure TD10.dep_0080D024; begin end;
procedure TO3.dep_0073AB0C(X: Single); begin end;
procedure TO3.dep_0073AAC8(X: Single); begin end;
function TD1824.dep_0073B8E4: TO3; begin end;
procedure TDA0.dep_004EF2C0(const X: string); begin end;
procedure TO2.dep_0080B234(X: Single); begin end;
procedure TO2.dep_0080B24C(X: Single); begin end;
procedure TO2.dep_0080B208(const V: TAffineVector); begin end;
procedure TO2.dep_0080A294(X: Single); begin end;
procedure TO2.dep_0080B264(X: Single); begin end;
procedure TO2.dep_004CB434(X: Single); begin end;
procedure TO2.dep_0080B0CC; begin end;
function TD1810.dep_00710220: Pointer; begin end;
function TO48.dep_007CA824: Boolean; begin end;
procedure TO48.dep_007CA724(B: Boolean); begin end;
procedure TO48.dep_007CCA74(X: Single); begin end;
function TP1.dep_0078EC3C(A, B: string; const V: TAffineVector; C1, C2, C3, C4, C5, C6, C7: Integer): TO48; begin end;
function dep_004A6A5C(X: Single): Integer; begin end;
function dep_004A6AA0(X: Single): Integer; begin end;
function dep_004A2170(X, Y, Z: Single): TAffineVector; begin end;
function dep_004A2188(X, Y, Z: Single): TAffineVector; begin end;
function dep_004A2144(X, Y, Z: Single): TAffineVector; begin end;
procedure dep_004A3B9C(var V: TAffineVector; A: Single); begin end;
function dep_004A3C7C(const V: TAffineVector; A: Single): TAffineVector; begin end;
procedure dep_004A35D4(var V: TAffineVector; S: Single); begin end;
function dep_004A2504(const A, B: TAffineVector): TAffineVector; begin end;
function dep_004A2A60(const A: TAffineVector; const B): TAffineVector; begin end;
function dep_004A29D0(const A: TAffineVector; const B): Single; begin end;
function dep_004A3308(const V: TAffineVector): TAffineVector; begin end;
function dep_004A31FC(const V: TAffineVector): Single; begin end;
function dep_0050DBF0(A, B: Single): Single; begin end;
function dep_004A6520(X: Single): Single; begin end;
function dep_004A6B30(X, Lo, Hi: Single): Boolean; begin end;
function dep_00403A28(A, B: Single): Extended; begin end;
function dep_004A2B6C(X: Single): Single; begin end;
function dep_004A36CC(const V: TVector; S: Single): TVector; begin end;
function dep_004A368C(const V: TAffineVector; S: Single): TAffineVector; begin end;
function dep_008CECB0(const S: string): string; begin end;
function dep_0080C5D0(P: Pointer): TO2; begin end;
end.
