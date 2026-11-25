unit GB0077621C;
{$G+}
interface
uses GC0077621C;
type
TSL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; 
  function Count: Integer; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual;
  procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual;
  procedure V18; virtual; procedure V19; virtual; procedure V20; virtual;
  function IndexOf(const S: AnsiString): Integer; virtual;
end;
TU = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$D8-$65-1] of Byte;
  FD8: TU;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; 
  procedure V14(B: Boolean); virtual;
end;
TL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
procedure V16; virtual; procedure V17; virtual; 
  procedure V18; virtual;
  procedure dep_0089DD90(U: TU);
end;
TPl = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TU;
end;
TPls = class(TObject)
  function dep_0078FFF4: Integer;
  function dep_0078F8E4(I: Integer): TPl;
end;
TV0077621C = class(TObject)
  Pad0: array[0..$238-5] of Byte;
  F238: TL;
  F23C: TSL;
  F240: TSL;
  procedure sub_0077621C;
end;
function dep_0040BD3C(I: Integer): AnsiString;
implementation
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V3; begin end;
procedure TSL.V4; begin end;
function TSL.Count: Integer; begin Result := 0; end;
procedure TSL.V6; begin end; procedure TSL.V7; begin end; procedure TSL.V8; begin end; procedure TSL.V9; begin end;
procedure TSL.V10; begin end; procedure TSL.V11; begin end; procedure TSL.V12; begin end; procedure TSL.V13; begin end;
procedure TSL.V14; begin end; procedure TSL.V15; begin end; procedure TSL.V16; begin end; procedure TSL.V17; begin end;
procedure TSL.V18; begin end; procedure TSL.V19; begin end; procedure TSL.V20; begin end;
function TSL.IndexOf(const S: AnsiString): Integer; begin Result := 0; end;
procedure TU.V0; begin end;
procedure TU.V1; begin end;
procedure TU.V2; begin end;
procedure TU.V3; begin end;
procedure TU.V4; begin end;
procedure TU.V5; begin end;
procedure TU.V6; begin end;
procedure TU.V7; begin end;
procedure TU.V8; begin end;
procedure TU.V9; begin end;
procedure TU.V10; begin end;
procedure TU.V11; begin end;
procedure TU.V12; begin end;
procedure TU.V13; begin end;
procedure TU.V14(B: Boolean); begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
procedure TL.dep_0089DD90(U: TU); begin end;
function TPl.dep_0078EDEC: Integer; begin Result := 0; end;
function TPl.dep_0078E3E8(I: Integer): TU; begin Result := nil; end;
function TPls.dep_0078FFF4: Integer; begin Result := 0; end;
function TPls.dep_0078F8E4(I: Integer): TPl; begin Result := nil; end;
function dep_0040BD3C(I: Integer): AnsiString; begin Result := ''; end;
procedure TV0077621C.sub_0077621C;
var P: TPl; I, J: Integer; B1, B2: Boolean; U: TU;
begin
  F238.V18;
  if (F240.Count > 0) or (F23C.Count > 0) then
    for I := 0 to TPls(dep_008FA508.F60).dep_0078FFF4 - 1 do
    begin
      P := TPls(dep_008FA508.F60).dep_0078F8E4(I);
      B1 := F240.IndexOf(dep_0040BD3C(P.FC)) > -1;
      B2 := F23C.IndexOf(dep_0040BD3C(P.FC)) > -1;
      if ((F240.Count > 0) and B1) or ((F23C.Count > 0) and not B2) then
        Continue;
      for J := 0 to P.dep_0078EDEC - 1 do
      begin
        U := P.dep_0078E3E8(J);
        if U.F64 then
        begin
          F238.dep_0089DD90(U);
          U.V14(False);
          if (U.FD8 <> nil) and U.FD8.F64 then
          begin
            F238.dep_0089DD90(U.FD8);
            U.FD8.V14(False);
          end;
        end;
      end;
    end;
end;
end.
