unit GB00817A64;
interface
uses GC00817A64;
type
  TCell = record H: ShortInt; Pad: array[0..11] of Byte; end;
  TM = class(TObject)
    F4, F8: Integer;
    function dep_0082ED00(X, Y: Integer): TCell;
    function dep_0082EDCC(X, Y: Integer): Extended;
    function dep_0082EBC0(X, Y: Integer): TRec16;
  end;
  TX = class(TObject)
    Pad0: array[0..$A0-5] of Byte;
    FA0: TM;
    Pad1: array[0..$150-$A4-1] of Byte;
    F150: Boolean;
    function dep_0081348C(X, Y: Integer): Boolean;
    procedure sub_00817A64(X, Y, Z: Single; var H: Single; var C: TRec16);
  end;
function dep_004A6AA0(V: Single): Integer;
function dep_0043A13C(A, B: Integer): Integer;
function dep_0082E10C(const R: TCell): ShortInt;
implementation
function TM.dep_0082ED00(X, Y: Integer): TCell; begin end;
function TM.dep_0082EDCC(X, Y: Integer): Extended; begin Result := 0; end;
function TM.dep_0082EBC0(X, Y: Integer): TRec16; begin end;
function TX.dep_0081348C(X, Y: Integer): Boolean; begin Result := False; end;
function dep_004A6AA0(V: Single): Integer; begin Result := 0; end;
function dep_0043A13C(A, B: Integer): Integer; begin Result := 0; end;
function dep_0082E10C(const R: TCell): ShortInt; begin Result := 0; end;
procedure TX.sub_00817A64(X, Y, Z: Single; var H: Single; var C: TRec16);
var
  CX, CY, IX, IY, A, KX, KY: Integer;
  M: TM;
  B: Integer;
begin
  M := FA0;
  A := dep_004A6AA0(X);
  B := dep_004A6AA0(-Y);
  CX := M.F4 div 2 + A;
  CY := M.F8 div 2 + B;
  IX := dep_0043A13C(CX, M.F4 - 1);
  IY := dep_0043A13C(CY, M.F8 - 1);
  if X - A < 0.5 then
    KX := IX * 2
  else
    KX := IX * 2 + 1;
  if -Y - B < 0.5 then
    KY := IY * 2
  else
    KY := IY * 2 + 1;
  if -Y - B < dep_008FA714 then
    B := -B
  else
    B := -B - 1;
  if dep_0081348C(KX, KY) then
  begin
    H := dep_0082E10C(FA0.dep_0082ED00(IX, IY)) + M.dep_0082EDCC(CX, M.F8 div 2 + B) + 0.5;
  end
  else
  begin
    H := M.dep_0082ED00(IX, IY).H + M.dep_0082EDCC(CX, M.F8 div 2 + B);
  end;
  if not F150 then
    C := dep_008F4AF4
  else
    C := M.dep_0082EBC0(CX, CY);
end;

end.
