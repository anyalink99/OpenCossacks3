unit GB00760E40;
{$G+}
interface
uses GC00760E40;
type
TWB = class;
TW4 = class(TObject)
  F4: TWB;
end;
TW10 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
end;
TWB = class(TObject)
  F4: TW4;
  Pad0: array[0..7] of Byte;
  F10: TW10;
  Pad1: array[0..55] of Byte;
  F4C: Integer;
end;
TC007C3160 = class(TWB)
  function dep_007C330C: Boolean;
  procedure dep_007CA360(N: Integer);
end;
TV00760E40 = class(TObject)
  procedure sub_00760E40(B: TWB; C: Integer; var X, Y, Z: Integer);
end;
implementation
procedure TC007C3160.dep_007CA360(N: Integer); begin end;
function TC007C3160.dep_007C330C: Boolean; begin Result := False; end;
procedure TV00760E40.sub_00760E40(B: TWB; C: Integer; var X, Y, Z: Integer);
var O: TWB; P: TWB; S4: TObject; S1, S2, S3, S5, S6: Integer;
begin
  B := B; B := B; B := B; B := B;
  O := B;
  if O.F4C <> 0 then begin
    O := O.F4.F4;
    if (O is TC007C3160) and TC007C3160(O).dep_007C330C then begin
      S1 := dep_0090448C;
      S2 := dep_00904490;
      S3 := dep_00904494;
      S4 := dep_00904464;
      S5 := dep_00904468;
      S6 := dep_0090446C;
      dep_00904464 := B;
      dep_00904468 := C;
      P := B;
      dep_0090446C := P.F10.F3C;
      TC007C3160(O).dep_007CA360(P.F4C);
      X := dep_0090448C;
      Y := dep_00904490;
      Z := dep_00904494;
      dep_0090448C := S1;
      dep_00904490 := S2;
      dep_00904494 := S3;
      dep_00904464 := S4;
      dep_00904468 := S5;
      dep_0090446C := S6;
    end;
  end;
end;
end.
