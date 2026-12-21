unit XHardwareInfo;
{$I oc3.inc}

{ Hardware detection of the game (native unit XHardwareInfo): TXHardwareInfo (VMT 0x8D24FC, InstanceSize $60) reads
  the CPU features and memory (CPUInfo), the OpenGL strings of a memory viewer context, and writes/reads the hardware
  info file. The unit initialization queries the Direct3D 9 adapter identifier (0x8D2FCC).
  Ported from this repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe.

  The adapter globals (0x902DD0..0x902DF4) and the vendor tables (0x8F4C94..0x8F4CD8) are reached by the original
  only through the pointer table, from this unit; they are declared here. 0x902DDC is OSWContext.G00902DDC. }

interface

uses
  Windows, Classes, SysUtils, OSWOpenGL, OSWContext, OSWScene, OSWSerializer, OSWApplicationFileIO, CPUInfo;

type
  TXHardwareInfo = class(TObject)
  public
    FVendor: AnsiString;                         { 04 }
    FMMX: Boolean;                               { 08 }
    FSSE: Boolean;                               { 09 }
    FSSE2: Boolean;                              { 0A }
    FSSE3: Boolean;                              { 0B }
    FSSE4: Boolean;                              { 0C }
    FHTT: Boolean;                               { 0D }
    FAMDMMX: Boolean;                            { 0E }
    F3DNow: Boolean;                             { 0F }
    F3DNow2: Boolean;                            { 10 }
    FNumLogicalProc: Integer;                    { 14 }
    FNumCores: Integer;                          { 18 }
    FMaxMhz: Cardinal;                           { 1C }
    FCurrentMhz: Cardinal;                       { 20 }
    FTotalPhys: Int64;                           { 28 }
    FAvailPhys: Int64;                           { 30 }
    FTotalVirtual: Int64;                        { 38 }
    FAvailVirtual: Int64;                        { 40 }
    FViewer: TOSWMemoryViewer;                   { 48 }
    FGLVendor: AnsiString;                       { 4C }
    FGLRenderer: AnsiString;                     { 50 }
    FGLVersion: AnsiString;                      { 54 }
    FVersion: AnsiString;                        { 58 }
    FHardwareAcceleration: Boolean;              { 5C the OpenGL context could be activated }
    FAcceleration: TOSWContextAcceleration;      { 5D }
    constructor Create;                                                     { 0x8D2540 }
    destructor Destroy; override;                                           { 0x8D2594 }
    procedure Sub_008D25C4;                                                 { CPU and memory }
    procedure Sub_008D2618;                                                 { OpenGL strings }
    function Sub_008D2758: Boolean;                                         { FBO support }
    function Sub_008D2760: Boolean;                                         { GLSL support }
    function Sub_008D2784: Boolean;                                         { shadow support }
    function Sub_008D27A8: Boolean;                                         { shadow ambient support }
    function Sub_008D27B0: Boolean;                                         { pbuffer support }
    function Sub_008D27B8: Boolean;                                         { multitexture support }
    function Sub_008D27C0: Boolean;                                         { multisample support }
    function Sub_008D27C8: Boolean;                                         { S3TC support }
    procedure Sub_008D280C(const FileName: AnsiString);                     { save the info file }
    function Sub_008D2F14(const FileName: AnsiString): Boolean;             { read the version of an info file }
    property Version: AnsiString read FVersion;
    property F58: AnsiString read FVersion;
  end;

const
  { 0x8FB90C }
  cAccelerationNames: array[TOSWContextAcceleration] of AnsiString = ('chaUnknown', 'chaHardware', 'chaSoftware');
  { 0x8F4C94: PCI vendor ids of the known adapters }
  cKnownAdapterVendorIds: array[0..7] of Integer = ($10DE, $1002, $163C, $8086, $5333, $3D3D, $102B, $1039);
  { 0x8F4CB4 }
  cAdapterVendorNames: array[0..7] of AnsiString = ('NVIDIA', 'ATI', 'INTEL', 'INTEL', 'S3', '3DLABS', 'MATROX', 'SIS');

var
  AdapterQueried: Boolean = False;              { 0x8F4CD4 }
  AdapterVendorKnown: Boolean = False;          { 0x8F4CD8 }
  AdapterVendorIndex: Byte;                     { 0x902DD0 }
  AdapterProduct: Word;                         { 0x902DD2 }
  AdapterVersion: Word;                         { 0x902DD4 }
  AdapterSubVersion: Word;                      { 0x902DD6 }
  AdapterBuild: Word;                           { 0x902DD8 }
  AdapterDriver: AnsiString;                    { 0x902DE0 }
  AdapterDescription: AnsiString;               { 0x902DE4 }
  AdapterDeviceName: AnsiString;                { 0x902DE8 }
  AdapterVendorId: Word;                        { 0x902DEC }
  AdapterDeviceId: Word;                        { 0x902DEE }
  AdapterSubSysId: Word;                        { 0x902DF0 }
  AdapterRevision: Word;                        { 0x902DF2 }
  AdapterWHQLLevel: Word;                       { 0x902DF4 }

procedure Sub_008D2FCC;                                                     { query the D3D9 adapter identifier }

implementation

uses
  D7StrFloat;

type
  { D3DADAPTER_IDENTIFIER9 (size $44C) }
  TD3DAdapterIdentifier9 = packed record
    Driver: array[0..511] of AnsiChar;           { 000 }
    Description: array[0..511] of AnsiChar;      { 200 }
    DeviceName: array[0..31] of AnsiChar;        { 400 }
    DriverVersionLowPart: LongWord;              { 420 }
    DriverVersionHighPart: LongWord;             { 424 }
    VendorId: LongWord;                          { 428 }
    DeviceId: LongWord;                          { 42C }
    SubSysId: LongWord;                          { 430 }
    Revision: LongWord;                          { 434 }
    DeviceIdentifier: TGUID;                     { 438 }
    WHQLLevel: LongWord;                         { 448 }
  end;

  PD3D9Vtbl = ^TD3D9Vtbl;
  TD3D9Vtbl = record
    QueryInterface: Pointer;
    AddRef: Pointer;
    Release: function(Self: Pointer): LongWord; stdcall;                    { +08 }
    RegisterSoftwareDevice: Pointer;
    GetAdapterCount: Pointer;
    GetAdapterIdentifier: function(Self: Pointer; Adapter, Flags: LongWord;
      var Identifier: TD3DAdapterIdentifier9): HRESULT; stdcall;           { +14 }
  end;
  PD3D9 = ^PD3D9Vtbl;

function Direct3DCreate9(SDKVersion: LongWord): PD3D9; stdcall; external 'd3d9.dll';   { 0x8D1564 }

{ 0x8D2540 }
constructor TXHardwareInfo.Create;
begin
  inherited Create;
  FViewer := TOSWMemoryViewer.Create(nil);
  Sub_008D25C4;
  Sub_008D2618;
end;

{ 0x8D2594 }
destructor TXHardwareInfo.Destroy;
begin
  FViewer.Destroy;
  inherited Destroy;
end;

{ 0x8D25C4 }
procedure TXHardwareInfo.Sub_008D25C4;
begin
  Sub_00607A04(FVendor, FMMX, FSSE, FSSE2, FSSE3, FSSE4, FHTT, FAMDMMX, F3DNow, F3DNow2, FNumLogicalProc,
    FNumCores, FMaxMhz, FCurrentMhz);
  Sub_00607B60(FTotalPhys, FAvailPhys, FTotalVirtual, FAvailVirtual);
end;

{ 0x8D2618: every exception is swallowed (the original has an empty except block) }
procedure TXHardwareInfo.Sub_008D2618;
var
  Ctx: TOSWContext;
begin
  FHardwareAcceleration := False;
  FAcceleration := chaUnknown;
  try
    FViewer.Sub_004D2C60;
    Ctx := FViewer.Buffer.RenderingContext;
    if (Ctx <> nil) and Ctx.IsValid then
    begin
      FViewer.Buffer.RenderingContext.Sub_004C0464;
      FGLVendor := Trim(StrPas(PAnsiChar(glGetString($1F00))));
      FGLRenderer := Trim(StrPas(PAnsiChar(glGetString($1F01))));
      FGLVersion := Trim(StrPas(PAnsiChar(glGetString($1F02))));
      FAcceleration := FViewer.Buffer.RenderingContext.Acceleration;
      FViewer.Buffer.RenderingContext.Sub_004C04C8;
      FHardwareAcceleration := True;
    end;
  except
  end;
end;

{ 0x8D2758 }
function TXHardwareInfo.Sub_008D2758: Boolean;
begin
  Result := GL_EXT_framebuffer_object;
end;

{ 0x8D2760 }
function TXHardwareInfo.Sub_008D2760: Boolean;
begin
  if (not GL_ARB_shader_objects) or (not GL_ARB_fragment_shader) or (not GL_ARB_vertex_shader) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

{ 0x8D2784 }
function TXHardwareInfo.Sub_008D2784: Boolean;
begin
  if (not GL_ARB_depth_texture) or (not GL_ARB_shadow) or (not GL_ARB_multitexture) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

{ 0x8D27A8 }
function TXHardwareInfo.Sub_008D27A8: Boolean;
begin
  Result := GL_ARB_shadow_ambient;
end;

{ 0x8D27B0 }
function TXHardwareInfo.Sub_008D27B0: Boolean;
begin
  Result := WGL_ARB_pbuffer;
end;

{ 0x8D27B8 }
function TXHardwareInfo.Sub_008D27B8: Boolean;
begin
  Result := GL_ARB_multitexture;
end;

{ 0x8D27C0 }
function TXHardwareInfo.Sub_008D27C0: Boolean;
begin
  Result := GL_ARB_multisample;
end;

{ 0x8D27C8 }
function TXHardwareInfo.Sub_008D27C8: Boolean;
begin
  Result := GL_EXT_texture_compression_s3tc;
end;

{ 0x8D280C: the hardware info file (version 2.0); nothing when FileName is empty }
procedure TXHardwareInfo.Sub_008D280C(const FileName: AnsiString);
var
  Doc: TOSWParserEx;
  N: TOSWParserStruct;
begin
  if FileName = '' then Exit;
  Doc := TOSWParserEx.Create;
  N := Doc.Sub_00899DBC(nil, '', '', '');
  FVersion := '2.0';
  N.Sub_008971C4('Version', FVersion);
  N.Sub_00896E90('MMX', FMMX);
  N.Sub_00896E90('SSE', FSSE);
  N.Sub_00896E90('SSE2', FSSE2);
  N.Sub_00896E90('SSE3', FSSE3);
  N.Sub_00896E90('SSE4', FSSE4);
  N.Sub_00896E90('HTT', FHTT);
  N.Sub_00896E90('AMDMMX', FAMDMMX);
  N.Sub_00896E90('_3DNow', F3DNow);
  N.Sub_00896E90('_3DNow2', F3DNow2);
  N.Sub_00897468('MaxMhz', FMaxMhz);
  N.Sub_00897468('CurrentMhz', FCurrentMhz);
  N.Sub_00897468('NumLogicalProc', LongWord(FNumLogicalProc));
  N.Sub_00897468('NumCores', LongWord(FNumCores));
  N.Sub_00897468('dwTotalPhys', LongWord(FTotalPhys));
  N.Sub_008971C4('GLVendor', FGLVendor);
  N.Sub_008971C4('GLRenderer', FGLRenderer);
  N.Sub_008971C4('GLVersion', FGLVersion);
  N.Sub_00896E90('GLFBOSupport', Sub_008D2758);
  N.Sub_00896E90('GLSLSupport', Sub_008D2760);
  N.Sub_00896E90('GLShadowSupport', Sub_008D2784);
  N.Sub_00896E90('GLShadowAmbientSupport', Sub_008D27A8);
  N.Sub_00896E90('GLPBufferSupport', Sub_008D27B0);
  N.Sub_00896E90('GLMultitextureSupport', Sub_008D27B8);
  N.Sub_00896E90('GLMultisampleSupport', Sub_008D27C0);
  N.Sub_00896E90('GLTextureCompressionS3TCSupport', Sub_008D27C8);
  N.Sub_008971C4('Acceleration', cAccelerationNames[FAcceleration]);
  if (AdapterVendorIndex >= 0) and (AdapterVendorIndex <= 7) then
    N.Sub_008971C4('AdapterVendor', cAdapterVendorNames[AdapterVendorIndex]);
  N.Sub_008973DC('AdapterProduct', AdapterProduct);
  N.Sub_008973DC('AdapterVersion', AdapterVersion);
  N.Sub_008973DC('AdapterSubVersion', AdapterSubVersion);
  N.Sub_008973DC('AdapterBuild', AdapterBuild);
  N.Sub_00897468('AdapterSubVersionBuild', LongWord(G00902DDC));
  N.Sub_008971C4('AdapterDriver', AdapterDriver);
  N.Sub_008971C4('AdapterDescription', AdapterDescription);
  N.Sub_008971C4('AdapterDeviceName', AdapterDeviceName);
  N.Sub_008973DC('AdapterVendorId', AdapterVendorId);
  N.Sub_008973DC('AdapterDeviceId', AdapterDeviceId);
  N.Sub_008973DC('AdapterSubSysId', AdapterSubSysId);
  N.Sub_008973DC('AdapterRevision', AdapterRevision);
  N.Sub_008973DC('AdapterWHQLLevel', AdapterWHQLLevel);
  Doc.Sub_0089940C(FileName);
  Doc.Destroy;
end;

{ 0x8D2F14 }
function TXHardwareInfo.Sub_008D2F14(const FileName: AnsiString): Boolean;
var
  Doc: TOSWParserEx;
  N: TOSWParserStruct;
begin
  Result := False;
  if Sub_004C3618(FileName) then
  begin
    Doc := TOSWParserEx.Create;
    Doc.Sub_008990CC(FileName);
    N := Doc.Sub_008990A4(0);
    if N <> nil then
    begin
      Result := True;
      FVersion := N.Sub_00896BAC('Version', '');
    end;
    Doc.Destroy;
  end;
end;

{ 0x8D2FCC: once; the identifier is read even when GetAdapterIdentifier failed (as the original) }
procedure Sub_008D2FCC;
var
  D3D: PD3D9;
  Ident: TD3DAdapterIdentifier9;
  H: Integer;
  J: Byte;
begin
  if AdapterQueried then Exit;
  D3D := nil;
  try
    D3D := Direct3DCreate9($80000020);
    H := D3D^^.GetAdapterIdentifier(D3D, 0, 0, Ident);
    if not Failed(H) then
    begin
      J := 0;
      repeat
        if LongWord(cKnownAdapterVendorIds[J]) = Ident.VendorId then
        begin
          AdapterVendorIndex := J;
          AdapterVendorKnown := True;
          Break;
        end;
        Inc(J);
      until J = 8;
    end;
    AdapterProduct := HiWord(Ident.DriverVersionHighPart);
    AdapterVersion := Word(Ident.DriverVersionHighPart);
    AdapterSubVersion := HiWord(Ident.DriverVersionLowPart);
    AdapterBuild := Word(Ident.DriverVersionLowPart);
    H := 0;
    AdapterDriver := '';
    while (Ident.Driver[H] <> #0) and (H < $200) do
    begin
      AdapterDriver := AdapterDriver + Ident.Driver[H];
      Inc(H);
    end;
    H := 0;
    AdapterDescription := '';
    while (Ident.Description[H] <> #0) and (H < $200) do
    begin
      AdapterDescription := AdapterDescription + Ident.Description[H];
      Inc(H);
    end;
    H := 0;
    AdapterDeviceName := '';
    while (Ident.DeviceName[H] <> #0) and (H < $20) do
    begin
      AdapterDeviceName := AdapterDeviceName + Ident.DeviceName[H];
      Inc(H);
    end;
    AdapterVendorId := Word(Ident.VendorId);
    AdapterDeviceId := Word(Ident.DeviceId);
    AdapterSubSysId := Word(Ident.SubSysId);
    AdapterRevision := Word(Ident.Revision);
    AdapterWHQLLevel := Word(Ident.WHQLLevel);
    G00902DDC := Cardinal(D7StrToIntDef(IntToStr(AdapterSubVersion) + IntToStr(AdapterBuild), AdapterBuild));
  finally
    if D3D <> nil then D3D^^.Release(D3D);
    AdapterQueried := True;
  end;
end;

initialization
  Sub_008D2FCC;    { 0x8D32D4 }

end.
