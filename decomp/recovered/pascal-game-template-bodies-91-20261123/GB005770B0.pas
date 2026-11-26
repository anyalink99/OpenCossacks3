unit GB005770B0;
{$G+}
interface
uses GC005770B0;
type
TE = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10, F14: AnsiString;
end;
TN = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TE;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_0089917C(X: TN): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TM = class(TObject)
  function dep_0082E650(const S: AnsiString): Integer;
end;
TD00576D04 = class(TObject)
  F4: AnsiString;
  F8: array[0..5] of Integer;
  F20: TObject;
  F24: TVec4;
  F34: TVec4;
  Pad0: array[0..$85-$44-1] of Byte;
  F85: Boolean;
  constructor dep_00576D04;
  procedure dep_00576E30(M: TM);
  procedure dep_00576E08(B: Byte);
  procedure dep_00576CA8;
end;
TD00576D04C = class of TD00576D04;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TM;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function dep_00576FD8(const S: AnsiString): Integer;
  procedure dep_0057701C(O: TD00576D04);
  procedure sub_005770B0(X: TN);
end;
function dep_00576914(const S: AnsiString): Byte;
function dep_0040BDDC(const A, B: AnsiString): Integer;
var dep_00894E68: TD008986C0C;
var dep_005769FC: TD00576D04C;
implementation
function TN.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TE; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_0089917C(X: TN): Boolean; begin Result := False; end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TM.dep_0082E650(const S: AnsiString): Integer; begin Result := 0; end;
constructor TD00576D04.dep_00576D04; begin end;
procedure TD00576D04.dep_00576E30(M: TM); begin end;
procedure TD00576D04.dep_00576E08(B: Byte); begin end;
procedure TD00576D04.dep_00576CA8; begin end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
function TV.dep_00576FD8(const S: AnsiString): Integer; begin Result := 0; end;
procedure TV.dep_0057701C(O: TD00576D04); begin end;
function dep_00576914(const S: AnsiString): Byte; begin Result := 0; end;
function dep_0040BDDC(const A, B: AnsiString): Integer; begin Result := 0; end;
procedure TV.sub_005770B0(X: TN);
var S: AnsiString; I, J: Integer; L: TD008986C0; B: Byte; O: TD00576D04;
begin
  O := O;
  if X <> nil then begin
    V2;
    L := dep_00894E68.dep_008986C0;
    if L.dep_0089917C(X) then
      for I := 0 to L.dep_0089909C - 1 do begin
        X := L.dep_008990A4(I);
        if X.dep_00895F6C(S, 'Name') then
          if dep_00576FD8(S) <= -1 then begin
            O := dep_005769FC.dep_00576D04;
            O.F4 := S;
            O.dep_00576E30(F18);
            O.F20 := Self;
            dep_0057701C(O);
            if X.dep_00895F6C(S, 'Default') then
              O.dep_00576E08(dep_00576914(S));
            O.F34 := X.dep_00896CD4('TextureOffset', dep_008F4B04, 4);
            O.F24 := X.dep_00896CD4('TextureScale', dep_008F4AE4, 4);
            O.dep_00576CA8;
            O.F85 := X.dep_008967B4('CoverDisabled', False);
            X := X.dep_008959F8('seasons');
            if X <> nil then
              for J := 0 to X.dep_008959B0 - 1 do begin
                B := dep_00576914(X.dep_00895D5C(J).F14);
                if dep_0040BDDC(X.dep_00895D5C(J).F10, 'NULL') <> 0 then
                  O.F8[B] := F18.dep_0082E650(X.dep_00895D5C(J).F10);
              end;
          end;
      end;
    L.Destroy;
  end;
end;

end.
