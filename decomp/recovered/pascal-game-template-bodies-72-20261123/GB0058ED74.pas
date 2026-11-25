//extra GC0058ED74
unit GB0058ED74;
{$G+}
interface
uses GC0058ED74;
type
TN = class(TObject)
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer): Boolean;
end;
TDoc = class(TObject)
  function dep_0089917C(const S: AnsiString): Boolean;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0 = class(TDoc) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
TV0058ED74 = class(TObject)
  F4: Boolean;
  procedure dep_0058EAD0(W: Word);
  procedure dep_0058EB00(W: Word);
  procedure dep_0058EB90(W: Word);
  procedure dep_0058EBFC(B: Boolean);
  procedure dep_0058EC94(W: Word);
  procedure dep_0058ED04(B: Boolean);
  procedure dep_0058EC00(I: Integer);
  procedure dep_0058EC08(I: Integer);
  procedure dep_0058EC10(const V: TVec4);
  procedure dep_0058EC20(const V: TVec4);
  procedure sub_0058ED74(const FileName: AnsiString);
end;
var dep_00894E68: TD008986C0C;
implementation
function TN.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TDoc.dep_0089917C(const S: AnsiString): Boolean; begin Result := False; end;
function TDoc.dep_008990A4(I: Integer): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TV0058ED74.dep_0058EAD0(W: Word); begin end;
procedure TV0058ED74.dep_0058EB00(W: Word); begin end;
procedure TV0058ED74.dep_0058EB90(W: Word); begin end;
procedure TV0058ED74.dep_0058EBFC(B: Boolean); begin end;
procedure TV0058ED74.dep_0058EC94(W: Word); begin end;
procedure TV0058ED74.dep_0058ED04(B: Boolean); begin end;
procedure TV0058ED74.dep_0058EC00(I: Integer); begin end;
procedure TV0058ED74.dep_0058EC08(I: Integer); begin end;
procedure TV0058ED74.dep_0058EC10(const V: TVec4); begin end;
procedure TV0058ED74.dep_0058EC20(const V: TVec4); begin end;
procedure TV0058ED74.sub_0058ED74(const FileName: AnsiString);
var W: Integer; B: Boolean; V: TVec4; Doc: TDoc; N: TN;
begin
  Doc := dep_00894E68.dep_008986C0;
  if Doc.dep_0089917C(FileName) then begin
    N := Doc.dep_008990A4(0);
    if N <> nil then begin
      B := True;
      N.dep_00895DFC(B, 'active');
      F4 := B;
      W := 40;
      N.dep_00895E58(W, 'weather');
      dep_0058EAD0(W);
      W := 40;
      N.dep_00895E58(W, 'weathertarget');
      dep_0058EB00(W);
      W := 3600;
      N.dep_00895E58(W, 'weatherintervaltarget');
      dep_0058EB90(W);
      B := False;
      N.dep_00895DFC(B, 'weatherrandom');
      dep_0058EBFC(B);
      W := 3600;
      N.dep_00895E58(W, 'windintervaltarget');
      dep_0058EC94(W);
      B := False;
      N.dep_00895DFC(B, 'windrandom');
      dep_0058ED04(B);
      dep_0058EC00(N.dep_00896A8C('weatherrandomstart', 0));
      dep_0058EC08(N.dep_00896A8C('weatherrandomend', 100));
      V := dep_008F4AF4;
      N.dep_00896550(V, 'windvector', 4);
      dep_0058EC10(V);
      V := dep_008F4AF4;
      N.dep_00896550(V, 'windvectortarget', 4);
      dep_0058EC20(V);
    end;
  end;
  Doc.Free;
end;
end.
