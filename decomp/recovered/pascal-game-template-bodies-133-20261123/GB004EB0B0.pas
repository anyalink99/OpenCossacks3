unit GB004EB0B0;
interface
type
TMem = class(TObject) end;
TBuf = class(TObject)
  F4: Pointer; F8: Integer; FC: Integer;
  constructor dep_004C2214;
  procedure dep_004C26F8(V: Integer);
  procedure dep_004C272C(V: Integer);
end;
TBufC = class of TBuf;
TInfo = class(TObject)
  F4: Integer; F8: Integer;
  Pad: array[0..$90-$C-1] of Byte;
  F90: Integer; F94: Integer; F9C0: Integer; F9C: Pointer;
end;
TX = class(TObject)
  Pad: array[0..$2C-4-1] of Byte;
  F2C: TBuf; F30: TInfo;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  class function V12: TObject; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  function V16(O: TObject): TInfo; virtual;
  function sub_004EB0B0: TBuf;
end;
var dep_004C1FAC: TBufC;
procedure dep_004C21F4(const S; var D; N: Integer);
procedure dep_0088DA14(A: Pointer; B: TMem; C, D: Integer);
procedure dep_0088DCC8(A: Pointer; B: TMem; C, D: Integer);
procedure dep_0088DF98(A: Pointer; B: TMem; C, D: Integer);
implementation
constructor TBuf.dep_004C2214; begin end;
procedure TBuf.dep_004C26F8(V: Integer); begin end;
procedure TBuf.dep_004C272C(V: Integer); begin end;
procedure dep_0088DA14(A: Pointer; B: TMem; C, D: Integer); begin end;
procedure dep_0088DCC8(A: Pointer; B: TMem; C, D: Integer); begin end;
procedure dep_0088DF98(A: Pointer; B: TMem; C, D: Integer); begin end;
procedure dep_004C21F4(const S; var D; N: Integer); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
class function TX.V12: TObject; begin Result := nil; end;
procedure TX.V13; begin end; procedure TX.V14; begin end; procedure TX.V15; begin end;
function TX.V16(O: TObject): TInfo; begin Result := nil; end;
function TX.sub_004EB0B0: TBuf;
begin
  if (F2C = nil) and (V16(V12).F9C <> nil) then
  begin
    F2C := dep_004C1FAC.dep_004C2214;
    F2C.dep_004C26F8(F30.F94);
    F2C.dep_004C272C(F30.F90);
    with F30 do
      case F8 of
        $83F1: dep_0088DA14(F9C, F2C.F4, F94 * 1, F90);
        $83F2: dep_0088DCC8(F9C, F2C.F4, F94 * 1, F90);
        $83F3: dep_0088DF98(F9C, F2C.F4, F94 * 1, F90);
      end;
    dep_004C21F4(F2C.F4^, F2C.F4^, F2C.F8 * F2C.FC);
  end;
  Result := F2C;
end;
end.
