unit GB008D280C;
interface
uses GC008D280C;
type
TNode = class
  procedure dep_00896E90(const N: string; V: Boolean);
  procedure dep_008971C4(const N: string; const V: string);
  procedure dep_00897468(const N: string; V: Integer);
  procedure dep_008973DC(const N: string; V: Word);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B, C, D: Integer): TNode;
  procedure dep_0089940C(P: TObject);
end;
TD008986C0C = class of TD008986C0;
TC008D280C = class
  Pad0: array[0..3] of Byte; F8: Boolean; F9: Boolean; FA: Boolean; FB: Boolean; FC: Boolean; FD: Boolean; FE: Boolean; FF: Boolean; F10: Boolean; Pad1: array[0..2] of Byte; F14: Integer; F18: Integer; F1C: Integer; F20: Integer; Pad2: array[0..3] of Byte; F28: Integer; Pad3: array[0..31] of Byte; F4C: string;
  F50: string; F54: string; F58: string; Pad4: array[0..0] of Byte; F5D: Byte;
  function dep_008D2758: Boolean;
  function dep_008D2760: Boolean;
  function dep_008D2784: Boolean;
  function dep_008D27A8: Boolean;
  function dep_008D27B0: Boolean;
  function dep_008D27B8: Boolean;
  function dep_008D27C0: Boolean;
  function dep_008D27C8: Boolean;
  procedure sub_008D280C(P1: TObject);
end;
var dep_00894E68: TD008986C0C; dep_008FB90C: array[0..255] of string;
implementation
procedure TNode.dep_00896E90(const N: string; V: Boolean); begin end;
procedure TNode.dep_008971C4(const N: string; const V: string); begin end;
procedure TNode.dep_00897468(const N: string; V: Integer); begin end;
procedure TNode.dep_008973DC(const N: string; V: Word); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B, C, D: Integer): TNode; begin Result := nil end;
procedure TD008986C0.dep_0089940C(P: TObject); begin end;
function TC008D280C.dep_008D2758: Boolean; begin Result := False end;
function TC008D280C.dep_008D2760: Boolean; begin Result := False end;
function TC008D280C.dep_008D2784: Boolean; begin Result := False end;
function TC008D280C.dep_008D27A8: Boolean; begin Result := False end;
function TC008D280C.dep_008D27B0: Boolean; begin Result := False end;
function TC008D280C.dep_008D27B8: Boolean; begin Result := False end;
function TC008D280C.dep_008D27C0: Boolean; begin Result := False end;
function TC008D280C.dep_008D27C8: Boolean; begin Result := False end;
procedure TC008D280C.sub_008D280C(P1: TObject);
var Doc: TD008986C0; N: TNode;
begin
  if P1 <> nil then begin
    Doc := dep_00894E68.dep_008986C0;
    N := Doc.dep_00899DBC(0, 0, 0, 0);
    F58 := '2.0';
    N.dep_008971C4('Version', F58);
    N.dep_00896E90('MMX', F8);
    N.dep_00896E90('SSE', F9);
    N.dep_00896E90('SSE2', FA);
    N.dep_00896E90('SSE3', FB);
    N.dep_00896E90('SSE4', FC);
    N.dep_00896E90('HTT', FD);
    N.dep_00896E90('AMDMMX', FE);
    N.dep_00896E90('_3DNow', FF);
    N.dep_00896E90('_3DNow2', F10);
    N.dep_00897468('MaxMhz', F1C);
    N.dep_00897468('CurrentMhz', F20);
    N.dep_00897468('NumLogicalProc', F14);
    N.dep_00897468('NumCores', F18);
    N.dep_00897468('dwTotalPhys', F28);
    N.dep_008971C4('GLVendor', F4C);
    N.dep_008971C4('GLRenderer', F50);
    N.dep_008971C4('GLVersion', F54);
    N.dep_00896E90('GLFBOSupport', dep_008D2758);
    N.dep_00896E90('GLSLSupport', dep_008D2760);
    N.dep_00896E90('GLShadowSupport', dep_008D2784);
    N.dep_00896E90('GLShadowAmbientSupport', dep_008D27A8);
    N.dep_00896E90('GLPBufferSupport', dep_008D27B0);
    N.dep_00896E90('GLMultitextureSupport', dep_008D27B8);
    N.dep_00896E90('GLMultisampleSupport', dep_008D27C0);
    N.dep_00896E90('GLTextureCompressionS3TCSupport', dep_008D27C8);
    N.dep_008971C4('Acceleration', dep_008FB90C[F5D]);
    if (dep_00902DD0 >= 0) and (dep_00902DD0 <= 7) then N.dep_008971C4('AdapterVendor', dep_008F4CB4[dep_00902DD0]);
    N.dep_008973DC('AdapterProduct', dep_00902DD2);
    N.dep_008973DC('AdapterVersion', dep_00902DD4);
    N.dep_008973DC('AdapterSubVersion', dep_00902DD6);
    N.dep_008973DC('AdapterBuild', dep_00902DD8);
    N.dep_00897468('AdapterSubVersionBuild', dep_00902DDC);
    N.dep_008971C4('AdapterDriver', dep_00902DE0);
    N.dep_008971C4('AdapterDescription', dep_00902DE4);
    N.dep_008971C4('AdapterDeviceName', dep_00902DE8);
    N.dep_008973DC('AdapterVendorId', dep_00902DEC);
    N.dep_008973DC('AdapterDeviceId', dep_00902DEE);
    N.dep_008973DC('AdapterSubSysId', dep_00902DF0);
    N.dep_008973DC('AdapterRevision', dep_00902DF2);
    N.dep_008973DC('AdapterWHQLLevel', dep_00902DF4);
    Doc.dep_0089940C(P1);
    Doc.Destroy;
  end;
end;
end.
