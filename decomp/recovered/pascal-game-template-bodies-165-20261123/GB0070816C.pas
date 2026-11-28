unit GB0070816C;
interface
uses SysUtils;
type
  TN = class(TObject)
    FPad: array[0..11] of Byte;
    F10: string;
    function dep_008959F8(const Name: string): TN;
    function dep_008959B0: Integer;
    function dep_00895D5C(I: Integer): TN;
    function dep_00895430(const Name: string): TN;
    function dep_00896BAC(const Name, Def: string): string;
    procedure dep_008971C4(const Name, Value: string);
  end;
  TItem = class(TObject)
    FPad: array[0..15] of Byte;
    F14: Boolean;
    function dep_00892A9C(const S: string): Boolean;
    function dep_00892B44(const S: string; Mode: Word; B: Boolean): TObject;
  end;
  TL = class(TObject)
    function dep_0089339C: Integer;
    function dep_008933A4(I: Integer): TItem;
    function dep_008940FC(const S: string): string;
  end;
  TG = class(TObject)
    FPad: array[0..47] of Byte;
    F34: TL;
  end;
  TC00894E68 = class(TObject)
    constructor dep_008986C0;
    procedure dep_0089917C(S: TObject);
    function dep_0089909C: Integer;
    function dep_008990A4(I: Integer): TN;
  end;
  TX = class(TObject)
    FPad: array[0..171] of Byte;
    FB0: string;
    procedure sub_0070816C(const P1: string; P2: TN);
  end;
function dep_004C3FAC: Boolean;
function dep_004C3FB8: TG;
function dep_007080A8(N: TN; const S: string): Boolean;
function dep_007080FC(N: TN; const Name, Value: string): Boolean;
implementation
function TN.dep_008959F8(const Name: string): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00895430(const Name: string): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: string): string; begin Result := ''; end;
procedure TN.dep_008971C4(const Name, Value: string); begin end;
function TItem.dep_00892A9C(const S: string): Boolean; begin Result := False; end;
function TItem.dep_00892B44(const S: string; Mode: Word; B: Boolean): TObject; begin Result := nil; end;
function TL.dep_0089339C: Integer; begin Result := 0; end;
function TL.dep_008933A4(I: Integer): TItem; begin Result := nil; end;
function TL.dep_008940FC(const S: string): string; begin Result := ''; end;
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_0089917C(S: TObject); begin end;
function TC00894E68.dep_0089909C: Integer; begin Result := 0; end;
function TC00894E68.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function dep_004C3FAC: Boolean; begin Result := False; end;
function dep_004C3FB8: TG; begin Result := nil; end;
function dep_007080A8(N: TN; const S: string): Boolean; begin Result := False; end;
function dep_007080FC(N: TN; const Name, Value: string): Boolean; begin Result := False; end;
procedure TX.sub_0070816C(const P1: string; P2: TN);
var
  S: string;
  A, B: TObject;
  I: Integer;
  C, D: TC00894E68;
  E, F, G: TN;
  N1, N2, N3, N4, N5: TN;
  Nd: TN;
  J: Integer;
begin
  if not dep_004C3FAC then Exit;
  if P2 = nil then Exit;
  N1 := P2.dep_008959F8('files');
  N2 := P2.dep_008959F8('protected');
  N3 := P2.dep_008959F8('private');
  N4 := P2.dep_008959F8('serialized');
  N5 := P2.dep_008959F8('serialproc');
  for I := 0 to dep_004C3FB8.F34.dep_0089339C - 1 do
  begin
    if dep_004C3FB8.F34.dep_008933A4(I).F14 then Continue;
    if not dep_004C3FB8.F34.dep_008933A4(I).dep_00892A9C(dep_004C3FB8.F34.dep_008940FC(FB0)) then
    begin
      if P1 = '' then Continue;
      if not dep_004C3FB8.F34.dep_008933A4(I).dep_00892A9C(dep_004C3FB8.F34.dep_008940FC(P1)) then Continue;
    end;
    try
      C := nil;
      A := nil;
      D := nil;
      E := nil;
      A := dep_004C3FB8.F34.dep_008933A4(I).dep_00892B44(dep_004C3FB8.F34.dep_008940FC(FB0), $40, True);
      if A <> nil then
      begin
        C := TC00894E68.dep_008986C0;
        C.dep_0089917C(A);
        E := C.dep_008990A4(2);
        if E <> nil then
        begin
          S := E.dep_00896BAC('framework', '');
          if (S <> '') and dep_004C3FB8.F34.dep_008933A4(I).dep_00892A9C(dep_004C3FB8.F34.dep_008940FC(S)) then
          begin
            B := dep_004C3FB8.F34.dep_008933A4(I).dep_00892B44(dep_004C3FB8.F34.dep_008940FC(S), $40, True);
            D := TC00894E68.dep_008986C0;
            D.dep_0089917C(B);
            if D.dep_0089909C > 0 then
              E := D.dep_008990A4(0)
            else
              FreeAndNil(D);
            if B <> nil then FreeAndNil(B);
          end;
        end
        else if C <> nil then FreeAndNil(C);
        if A <> nil then FreeAndNil(A);
      end
      else if P1 <> '' then
      begin
        A := dep_004C3FB8.F34.dep_008933A4(I).dep_00892B44(dep_004C3FB8.F34.dep_008940FC(P1), $40, True);
        C := TC00894E68.dep_008986C0;
        C.dep_0089917C(A);
        if C.dep_0089909C > 0 then
          E := C.dep_008990A4(0)
        else
          FreeAndNil(C);
        if A <> nil then FreeAndNil(A);
      end;
      if E <> nil then
      begin
      Nd := E.dep_008959F8('files');
      if Nd <> nil then
        for J := 0 to Nd.dep_008959B0 - 1 do
          if not dep_007080A8(N1, Nd.dep_00895D5C(J).F10) then
          begin
            if N1 = nil then N1 := P2.dep_00895430('files');
            N1.dep_00895430('*').F10 := Nd.dep_00895D5C(J).F10;
          end;
      Nd := E.dep_008959F8('protected');
      if Nd <> nil then
        for J := 0 to Nd.dep_008959B0 - 1 do
          if not dep_007080A8(N2, Nd.dep_00895D5C(J).F10) then
          begin
            if N2 = nil then N2 := P2.dep_00895430('protected');
            N2.dep_00895430('*').F10 := Nd.dep_00895D5C(J).F10;
          end;
      Nd := E.dep_008959F8('private');
      if Nd <> nil then
        for J := 0 to Nd.dep_008959B0 - 1 do
          if not dep_007080A8(N3, Nd.dep_00895D5C(J).F10) then
          begin
            if N3 = nil then N3 := P2.dep_00895430('private');
            N3.dep_00895430('*').F10 := Nd.dep_00895D5C(J).F10;
          end;
      Nd := E.dep_008959F8('serialized');
      if Nd <> nil then
        for J := 0 to Nd.dep_008959B0 - 1 do
          if not dep_007080A8(N4, Nd.dep_00895D5C(J).F10) then
          begin
            if N4 = nil then N4 := P2.dep_00895430('serialized');
            N4.dep_00895430('*').F10 := Nd.dep_00895D5C(J).F10;
          end;
      Nd := E.dep_008959F8('serialproc');
      if Nd <> nil then
        for J := 0 to Nd.dep_008959B0 - 1 do
        begin
          G := Nd.dep_00895D5C(J);
          if not dep_007080FC(N5, 'type', G.dep_00896BAC('type', '')) then
          begin
            if N5 = nil then N5 := P2.dep_00895430('serialproc');
            F := N5.dep_00895430('*');
              F.dep_008971C4('type', G.dep_00896BAC('type', ''));
              F.dep_008971C4('serproc', G.dep_00896BAC('serproc', ''));
              F.dep_008971C4('unsproc', G.dep_00896BAC('unsproc', ''));
              F.dep_008971C4('sizproc', G.dep_00896BAC('sizproc', ''));
              F.dep_008971C4('postproc', G.dep_00896BAC('postproc', ''));
              F.dep_008971C4('seekproc', G.dep_00896BAC('seekproc', ''));
              F.dep_008971C4('over', G.dep_00896BAC('over', ''));
          end;
        end;
      end;
    finally
      if A <> nil then FreeAndNil(A);
      if C <> nil then FreeAndNil(C);
      if D <> nil then FreeAndNil(D);
    end;
  end;
end;
end.
