unit GB007053B8;
interface
type
TI64 = packed record Lo, Hi: Cardinal; end;
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_008967B4(const S: AnsiString; P: Integer): Boolean;
  function dep_00896BAC(const S: AnsiString; P3, P4, P5: Integer): AnsiString;
end;
TI = class(TObject)
  procedure dep_00892984(B: Boolean);
end;
TL = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Pointer;
  function dep_0089339C: Integer;
  function dep_008933A4(I: Integer): TI;
  procedure dep_00893DC4(P: Pointer; Q: Pointer);
end;
TA = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TL;
end;
PA = ^TA;
TV007053B8 = class(TObject)
  function dep_007052F0(B: Boolean; V: Int64): Boolean;
  procedure dep_00704920(B: Byte; P: Integer);
  function sub_007053B8(Node: TN): Integer;
end;
var dep_008FC160: PA;
function dep_0040C9EC(const S: AnsiString): Int64;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_008967B4(const S: AnsiString; P: Integer): Boolean; begin Result := False; end;
function TN.dep_00896BAC(const S: AnsiString; P3, P4, P5: Integer): AnsiString; begin Result := ''; end;
procedure TI.dep_00892984(B: Boolean); begin end;
function TL.dep_0089339C: Integer; begin Result := 0; end;
function TL.dep_008933A4(I: Integer): TI; begin Result := nil; end;
procedure TL.dep_00893DC4(P: Pointer; Q: Pointer); begin end;
function TV007053B8.dep_007052F0(B: Boolean; V: Int64): Boolean; begin Result := False; end;
procedure TV007053B8.dep_00704920(B: Byte; P: Integer); begin end;
function dep_0040C9EC(const S: AnsiString): Int64; begin Result := 0; end;
function TV007053B8.sub_007053B8(Node: TN): Integer;
var
  SA: Pointer absolute Self;
  RA: Integer absolute Result;
  V: UInt64;
  L: TN;
  I, K, J: Integer;
  B: Boolean;
begin
  Result := 0;
  while False and (@L = nil) do ;
  for I := 0 to dep_008FC160^.F34.dep_0089339C - 1 do
    dep_008FC160^.F34.dep_008933A4(I).dep_00892984(True);
  if (Node <> nil) and (Node.dep_008959F8('mods') <> nil) then
    L := Node.dep_008959F8('mods')
  else
    L := Node;
  if L <> nil then K := L.dep_008959B0 else K := 0;
  for J := K - 1 downto 0 do
  begin
    Node := L.dep_00895D5C(J);
    B := Node.dep_008967B4('dis', 0); B := B;
    V := dep_0040C9EC(Node.dep_00896BAC('tag', 0, 0, 0));
    if not B and (V > 0) and dep_007052F0(True, V) then
      Inc(Result);
  end;
  dep_008FC160^.F34.dep_00893DC4(dep_008FC160^.F34.F18, dep_008FC160);
  if Result = 0 then
    dep_00704920(5, 0);
end;
end.
