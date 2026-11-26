unit GB005B41B8;
interface
type TR = packed record
  Pad: array[0..5] of Byte;
  F6, FA: Integer;
end;
PR = ^TR;
TS = class(TObject)
  F4: Integer;
  F8: Boolean;
  function dep_005ABDB0(Buf: Pointer; N: Integer): Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: PR;
  FC: Integer;
  function dep_005B3E48: Boolean;
  function sub_005B41B8(B, C: Integer; P: TS): Boolean;
end;
implementation
function TS.dep_005ABDB0(Buf: Pointer; N: Integer): Integer; begin Result := 0; end;
function TX.dep_005B3E48: Boolean; begin Result := False; end;
function TX.sub_005B41B8(B, C: Integer; P: TS): Boolean;
var SB, SA: Integer; R: PR; Left, W: Integer;
begin
  Result := False;
  try
    if dep_005B3E48 then begin
      R := F8;
      SA := R.F6;
      SB := R.FA;
      R.F6 := B;
      R.FA := C;
      Left := FC;
      repeat
        W := P.dep_005ABDB0(@PChar(F8)[FC - Left], Left);
        if W = -1 then W := 0;
        Left := Left - W;
      until (Left <= 0) or not P.F8;
      R.F6 := SA;
      R.FA := SB;
      Result := True;
    end;
  except
  end;
end;
end.
