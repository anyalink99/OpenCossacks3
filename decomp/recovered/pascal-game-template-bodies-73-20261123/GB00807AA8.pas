unit GB00807AA8;
interface
type
TE = class(TObject)
  F4: AnsiString;
  F8: TObject;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0080713C(I: Integer): TE;
end;
TL2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00808114(I: Integer): TE;
end;
TD = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TL;
  Pad1: array[0..$2C-$28-1] of Byte;
  F2C: TL;
  Pad2: array[0..$34-$30-1] of Byte;
  F34: TL;
end;
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$20-$10-1] of Byte;
  F20: TL2;
  function dep_00807730(I: Integer): TD;
end;
TM = class(TObject)
  function dep_0080BF3C(const S: AnsiString): TObject;
end;
TK = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TM;
end;
TJ = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TK;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: TJ;
  function dep_0080793C(I: Integer): TI;
  procedure sub_00807AA8;
end;
function dep_008CEBEC(const S: AnsiString): AnsiString;
implementation
function TL.dep_0080713C(I: Integer): TE; begin Result := nil; end;
function TL2.dep_00808114(I: Integer): TE; begin Result := nil; end;
function TI.dep_00807730(I: Integer): TD; begin Result := nil; end;
function TM.dep_0080BF3C(const S: AnsiString): TObject; begin Result := nil; end;
function TV.dep_0080793C(I: Integer): TI; begin Result := nil; end;
function dep_008CEBEC(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TV.sub_00807AA8;
var I, J, K: Integer;
begin
  for I := 0 to FC - 1 do begin
    for J := 0 to dep_0080793C(I).FC - 1 do begin
      for K := 0 to dep_0080793C(I).dep_00807730(J).F24.FC - 1 do
        with dep_0080793C(I).dep_00807730(J).F24.dep_0080713C(K) do begin
          F8 := Self.F1C.F50.F5C.dep_0080BF3C(F4);
          if F8 = nil then dep_008CEBEC('Decal ' + F4 + ' doesn''t exist!');
        end;
      for K := 0 to dep_0080793C(I).dep_00807730(J).F2C.FC - 1 do
        with dep_0080793C(I).dep_00807730(J).F2C.dep_0080713C(K) do begin
          F8 := Self.F1C.F50.F5C.dep_0080BF3C(F4);
          if F8 = nil then dep_008CEBEC('Decal ' + F4 + ' doesn''t exist!');
        end;
      for K := 0 to dep_0080793C(I).dep_00807730(J).F34.FC - 1 do
        with dep_0080793C(I).dep_00807730(J).F34.dep_0080713C(K) do begin
          F8 := Self.F1C.F50.F5C.dep_0080BF3C(F4);
          if F8 = nil then dep_008CEBEC('Decal ' + F4 + ' doesn''t exist!');
        end;
    end;
    for J := 0 to dep_0080793C(I).F20.FC - 1 do
      with dep_0080793C(I).F20.dep_00808114(J) do
        F8 := Self.F1C.F50.F5C.dep_0080BF3C(F4);
  end;
end;

end.
