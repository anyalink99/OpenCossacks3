unit XHardwareInfo;
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface

uses OSWScene;

type
  TXHardwareInfo = class(TObject) // @size $60
  public
    CPUVendor: AnsiString; // @offset $04
    MMX: Boolean; // @offset $08
    SSE: Boolean; // @offset $09
    SSE2: Boolean; // @offset $0A
    SSE3: Boolean; // @offset $0B
    SSE4: Boolean; // @offset $0C
    HTT: Boolean; // @offset $0D
    AMDMMX: Boolean; // @offset $0E
    AMD_3DNow: Boolean; // @offset $0F
    AMD_3DNow2: Boolean; // @offset $10
    NumLogicalProc: LongWord; // @offset $14
    NumCores: LongWord; // @offset $18
    MaxMhz: LongWord; // @offset $1C
    CurrentMhz: LongWord; // @offset $20
{$IFNDEF LINUX}
    TotalPhysicalMemory: Int64; // @offset $28
    AvailablePhysicalMemory: Int64; // @offset $30
    TotalVirtualMemory: Int64; // @offset $38
    AvailableVirtualMemory: Int64; // @offset $40
{$ENDIF}
    Viewer: TOSWMemoryViewer; // @offset $48
    GLVendor: AnsiString; // @offset $4C
    GLRenderer: AnsiString; // @offset $50
    GLVersion: AnsiString; // @offset $54
    Version: AnsiString; // @offset $58
    OpenGLAvailable: Boolean; // @offset $5C
    Acceleration: Byte; // @offset $5D
{$IFDEF CPUX86_64}
    DedicatedVideoMemory: Int64;
    function GetVideoMemoryMB: Int64;
{$ENDIF}
    function GetGLFBOSupport: Boolean; // @addr $8D2758
    function GetGLSLSupport: Boolean; // @addr $8D2760
    function GetGLShadowSupport: Boolean; // @addr $8D2784
    function GetGLShadowAmbientSupport: Boolean; // @addr $8D27A8
    function GetGLPBufferSupport: Boolean; // @addr $8D27B0
    function GetGLMultiTextureSupport: Boolean; // @addr $8D27B8
    function GetGLMultiSampleSupport: Boolean; // @addr $8D27C0
    function GetGLTextureCompressionS3TCSupport: Boolean; // @addr $8D27C8
    constructor Create; // @addr $8D2540
    destructor Destroy; override; // @addr $8D2594
    procedure GetHardwareInfo; // @addr $8D25C4
    procedure GetVideoInfo; // @addr $8D2618
    procedure SaveToFile(const FileName: AnsiString); // @addr $8D280C
    function CompareFromFile(const FileName: AnsiString): Boolean; // @addr $8D2F14
  end;

{$IFNDEF LINUX}
procedure LoadAdapterInformation; // @addr $8D2FCC
{$ENDIF}

implementation

uses {$IFNDEF LINUX}Direct3D9, Windows, {$IFDEF CPUX86_64}OSWWin32Context, {$ENDIF}{$ENDIF}SysUtils, OSWContext, OSWOpenGL, OSWSerializer, XHardwareUtils, OSWApplicationFileIO;

{$IFNDEF LINUX}
{$IFDEF CPUX86_64}
const
  cMinFallbackRAMBytes  = Int64(4096) * 1024 * 1024;
  cMinFallbackVRAMBytes = Int64(4096) * 1024 * 1024;
  GL_GPU_MEMORY_INFO_TOTAL_AVAILABLE_MEMORY_NVX = $9048;
  GL_TEXTURE_FREE_MEMORY_ATI                    = $87FC;
  DXGI_ADAPTER_FLAG_SOFTWARE                    = 2;
  IID_IDXGIFactory1: TGUID = '{770aae78-f26f-4dba-a829-253c83d1b387}';

type
  TDXGIAdapterDesc1 = record
    Description: array[0..127] of WideChar;
    VendorId: Cardinal;
    DeviceId: Cardinal;
    SubSysId: Cardinal;
    Revision: Cardinal;
    DedicatedVideoMemory: PtrUInt;
    DedicatedSystemMemory: PtrUInt;
    SharedSystemMemory: PtrUInt;
    AdapterLuid: Int64;
    Flags: Cardinal;
    Pad: Cardinal;
  end;

  IDXGIObject = interface(IUnknown)
    ['{aec22fb8-76f3-4639-9be0-28eb43a67a2e}']
    function SetPrivateData(const Name: TGUID; DataSize: Cardinal; pData: Pointer): HResult; stdcall;
    function SetPrivateDataInterface(const Name: TGUID; pUnknown: IUnknown): HResult; stdcall;
    function GetPrivateData(const Name: TGUID; var pDataSize: Cardinal; pData: Pointer): HResult; stdcall;
    function GetParent(const riid: TGUID; out ppParent): HResult; stdcall;
  end;

  IDXGIAdapter = interface(IDXGIObject)
    ['{2411e7e1-12ac-4ccf-bd14-9798e8534dc0}']
    function EnumOutputs(Output: Cardinal; out ppOutput: Pointer): HResult; stdcall;
    function GetDesc(pDesc: Pointer): HResult; stdcall;
    function CheckInterfaceSupport(const InterfaceName: TGUID; out pUMDVersion: Int64): HResult; stdcall;
  end;

  IDXGIAdapter1 = interface(IDXGIAdapter)
    ['{29038f61-3839-4626-91fd-086879011a05}']
    function GetDesc1(out pDesc: TDXGIAdapterDesc1): HResult; stdcall;
  end;

  IDXGIFactory = interface(IDXGIObject)
    ['{7b7166ec-21c7-44ae-b21a-c9ae321ae369}']
    function EnumAdapters(Adapter: Cardinal; out ppAdapter: IDXGIAdapter): HResult; stdcall;
    function MakeWindowAssociation(WindowHandle: HWND; Flags: Cardinal): HResult; stdcall;
    function GetWindowAssociation(out pWindowHandle: HWND): HResult; stdcall;
    function CreateSwapChain(pDevice: IUnknown; pDesc: Pointer; out ppSwapChain: Pointer): HResult; stdcall;
    function CreateSoftwareAdapter(Module: HMODULE; out ppAdapter: IDXGIAdapter): HResult; stdcall;
  end;

  IDXGIFactory1 = interface(IDXGIFactory)
    ['{770aae78-f26f-4dba-a829-253c83d1b387}']
    function EnumAdapters1(Adapter: Cardinal; out ppAdapter: IDXGIAdapter1): HResult; stdcall;
    function IsCurrent: LongBool; stdcall;
  end;

  TCreateDXGIFactory1Proc = function(const riid: TGUID; out ppFactory: IDXGIFactory1): HResult; stdcall;

var
  gAdapter_DedicatedVRAMBytes: Int64 = 0;

function QueryDXGIAdapterInfo(var OutVRAMBytes: Int64; FillGlobalIfUnidentified: Boolean): Boolean;
var
  DxgiLib: HMODULE;
  CreateFactory1: TCreateDXGIFactory1Proc;
  Factory: IDXGIFactory1;
  Adapter: IDXGIAdapter1;
  Desc, BestDesc: TDXGIAdapterDesc1;
  HaveBest, BestIsHardware, IsHardware: Boolean;
  BestMem, CandidateMem: Int64;
  Idx: Cardinal;
  VendorIndex: TVendorIdentifier;
  DescWide: WideString;
begin
  Result := False;
  OutVRAMBytes := 0;
  DxgiLib := LoadLibrary('dxgi.dll');
  if DxgiLib = 0 then
    Exit;
  try
    CreateFactory1 := TCreateDXGIFactory1Proc(GetProcAddress(DxgiLib, 'CreateDXGIFactory1'));
    if not Assigned(CreateFactory1) then
      Exit;
    Factory := nil;
    if Failed(CreateFactory1(IID_IDXGIFactory1, Factory)) or (Factory = nil) then
      Exit;
    HaveBest := False;
    BestIsHardware := False;
    BestMem := -1;
    FillChar(BestDesc, SizeOf(BestDesc), 0);
    Idx := 0;
    while Idx < 16 do
    begin
      Adapter := nil;
      if Failed(Factory.EnumAdapters1(Idx, Adapter)) or (Adapter = nil) then
        Break;
      try
        FillChar(Desc, SizeOf(Desc), 0);
        if Succeeded(Adapter.GetDesc1(Desc)) then
        begin
          IsHardware := (Desc.Flags and DXGI_ADAPTER_FLAG_SOFTWARE) = 0;
          if Desc.DedicatedVideoMemory > 0 then
            CandidateMem := Int64(Desc.DedicatedVideoMemory)
          else
            CandidateMem := Int64(Desc.SharedSystemMemory);
          if (not HaveBest) or
             (IsHardware and (not BestIsHardware)) or
             ((IsHardware = BestIsHardware) and (CandidateMem > BestMem)) then
          begin
            BestDesc := Desc;
            BestIsHardware := IsHardware;
            BestMem := CandidateMem;
            HaveBest := True;
          end;
        end;
      finally
        Adapter := nil;
      end;
      Inc(Idx);
    end;
    Factory := nil;
    if HaveBest then
    begin
      if BestMem > 0 then
        OutVRAMBytes := BestMem;
      if FillGlobalIfUnidentified and (not gAdapter_Identified) then
      begin
        for VendorIndex := Low(cTVendorIdentifier) to High(cTVendorIdentifier) do
          if cTVendorIdentifier[VendorIndex] = BestDesc.VendorId then
          begin
            gAdapter_Vendor := VendorIndex;
            gAdapter_Identified := True;
            Break;
          end;
        if gAdapter_Description = '' then
        begin
          DescWide := PWideChar(@BestDesc.Description[0]);
          gAdapter_Description := Trim(AnsiString(DescWide));
        end;
        if gAdapter_VendorID = 0 then
          gAdapter_VendorID := Word(BestDesc.VendorId);
        if gAdapter_DeviceID = 0 then
          gAdapter_DeviceID := Word(BestDesc.DeviceId);
        if gAdapter_SubSysID = 0 then
          gAdapter_SubSysID := Word(BestDesc.SubSysId);
        if gAdapter_Revision = 0 then
          gAdapter_Revision := Word(BestDesc.Revision);
      end;
      Result := True;
    end;
  finally
    FreeLibrary(DxgiLib);
  end;
end;

function QueryActiveGLVideoMemoryBytes: Int64;
var
  MemKB: Integer;
  AtiMemKB: array[0..3] of Integer;
begin
  Result := 0;
  try
    MemKB := 0;
    glGetError;
    glGetIntegerv(GL_GPU_MEMORY_INFO_TOTAL_AVAILABLE_MEMORY_NVX, @MemKB);
    if (glGetError = 0) and (MemKB > 0) then
    begin
      Result := Int64(MemKB) * 1024;
      Exit;
    end;
    FillChar(AtiMemKB, SizeOf(AtiMemKB), 0);
    glGetError;
    glGetIntegerv(GL_TEXTURE_FREE_MEMORY_ATI, @AtiMemKB[0]);
    if (glGetError = 0) and (AtiMemKB[0] > 0) then
      Result := Int64(AtiMemKB[0]) * 1024;
    glGetError;
  except
    Result := 0;
  end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $8D2540 TXHardwareInfo_Create }
constructor TXHardwareInfo.Create;
begin
  inherited Create;
  Viewer := TOSWMemoryViewer.Create(nil);
  GetHardwareInfo;
  {$IFNDEF LINUX}GetVideoInfo;{$ENDIF}
end;
{ @end $8D2540 }

{ @routine $8D2594 TXHardwareInfo_Destroy }
destructor TXHardwareInfo.Destroy;
begin
  if Assigned(Viewer) then
  begin
    Viewer.Free;
    Viewer := nil;
  end;
  inherited Destroy;
end;
{ @end $8D2594 }

{ @routine $8D25C4 TXHardwareInfo_GetHardwareInfo }
procedure TXHardwareInfo.GetHardwareInfo;
{$IFNDEF LINUX}
{$IFDEF CPUX86_64}
var
  MemStatusFn: TQueryExtendedMemoryStatus;
  ExtStatus: _MEMORYSTATUSEX;
{$ENDIF}
{$ENDIF}
begin
  GetHardwareCPUInfo(CPUVendor, MMX, SSE, SSE2, SSE3, SSE4, HTT, AMDMMX,
    AMD_3DNow, AMD_3DNow2, NumLogicalProc, NumCores, MaxMhz, CurrentMhz);
{$IFDEF CPUX86_64}
  if NumCores = 0 then NumCores := 1;
  if NumLogicalProc = 0 then NumLogicalProc := NumCores;
  if MaxMhz = 0 then MaxMhz := 3000;
  if CurrentMhz = 0 then CurrentMhz := MaxMhz;
{$ENDIF}
{$IFNDEF LINUX}
{$IFDEF CPUX86_64}
  TotalPhysicalMemory := 0;
  AvailablePhysicalMemory := 0;
  TotalVirtualMemory := 0;
  AvailableVirtualMemory := 0;
{$ENDIF}
  GetHardwareRAMInfo(TotalPhysicalMemory, AvailablePhysicalMemory,
    TotalVirtualMemory, AvailableVirtualMemory);
{$IFDEF CPUX86_64}
  if TotalPhysicalMemory <= 0 then
  begin
    MemStatusFn := TQueryExtendedMemoryStatus(
      GetProcAddress(GetModuleHandle('kernel32.dll'), 'GlobalMemoryStatusEx'));
    if Assigned(MemStatusFn) then
    begin
      FillChar(ExtStatus, SizeOf(ExtStatus), 0);
      ExtStatus.Length := SizeOf(ExtStatus);
      if MemStatusFn(ExtStatus) and (ExtStatus.TotalPhys > 0) then
      begin
        TotalPhysicalMemory := ExtStatus.TotalPhys;
        AvailablePhysicalMemory := ExtStatus.AvailPhys;
        TotalVirtualMemory := ExtStatus.TotalVirtual;
        AvailableVirtualMemory := ExtStatus.AvailVirtual;
      end;
    end;
  end;
  if TotalPhysicalMemory <= 0 then
  begin
    TotalPhysicalMemory := cMinFallbackRAMBytes;
    if AvailablePhysicalMemory <= 0 then
      AvailablePhysicalMemory := cMinFallbackRAMBytes;
  end;
{$ENDIF}
{$ENDIF}
end;
{ @end $8D25C4 }

{ @routine $8D2618 TXHardwareInfo_GetVideoInfo }
procedure TXHardwareInfo.GetVideoInfo;
const
  GL_VENDOR = $1F00;
  GL_RENDERER = $1F01;
var
  P: PChar;
{$IFDEF CPUX86_64}
{$IFNDEF LINUX}
  FallbackWnd: HWND;
  FallbackDC: HDC;
  FallbackCtx: TOSWContext;
  GlVRAM: Int64;
{$ENDIF}
{$ENDIF}
begin
  OpenGLAvailable := False;
  Acceleration := 0;
{$IFDEF CPUX86_64}
{$IFNDEF LINUX}
  DedicatedVideoMemory := gAdapter_DedicatedVRAMBytes;
{$ELSE}
  DedicatedVideoMemory := 0;
{$ENDIF}
{$ENDIF}
  try
    if Assigned(Viewer) then
    begin
      Viewer.InstantiateRenderingContext;
      if Assigned(Viewer.FBuffer) and Assigned(Viewer.FBuffer.RenderingContext) and Viewer.FBuffer.RenderingContext.IsValid then
      begin
        Viewer.FBuffer.RenderingContext.Activate;
        try
          P := glGetString(GL_VENDOR);
          if P <> nil then GLVendor := Trim(StrPas(P)) else GLVendor := '';
          P := glGetString(GL_RENDERER);
          if P <> nil then GLRenderer := Trim(StrPas(P)) else GLRenderer := '';
          P := glGetString(GL_VERSION);
          if P <> nil then GLVersion := Trim(StrPas(P)) else GLVersion := '';
          Acceleration := Byte(Viewer.FBuffer.RenderingContext.Acceleration);
          OpenGLAvailable := True;
{$IFDEF CPUX86_64}
{$IFNDEF LINUX}
          if DedicatedVideoMemory <= 0 then
          begin
            GlVRAM := QueryActiveGLVideoMemoryBytes;
            if GlVRAM > 0 then
              DedicatedVideoMemory := GlVRAM;
          end;
{$ENDIF}
{$ENDIF}
        finally
          Viewer.FBuffer.RenderingContext.Deactivate;
        end;
      end;
    end;
  except
  end;
{$IFDEF CPUX86_64}
{$IFNDEF LINUX}
  { Fallback when WGL_ARB_pbuffer memory viewer fails on modern/hybrid Win64 drivers }
  if (not OpenGLAvailable) and Assigned(OSWContextManager) then
  begin
    FallbackWnd := 0;
    FallbackDC := 0;
    FallbackCtx := nil;
    try
      FallbackWnd := CreateUtilityWindow;
      if FallbackWnd <> 0 then
      begin
        FallbackDC := GetDC(FallbackWnd);
        if FallbackDC <> 0 then
        begin
          FallbackCtx := OSWContextManager.CreateContext;
          if Assigned(FallbackCtx) then
          begin
            FallbackCtx.SetOptions([rcoDoubleBuffered]);
            FallbackCtx.SetColorBits(32);
            FallbackCtx.SetDepthBits(24);
            FallbackCtx.SetAntiAliasing(aaNone);
            FallbackCtx.CreateContext(FallbackDC);
            if FallbackCtx.IsValid then
            begin
              FallbackCtx.Activate;
              try
                P := glGetString(GL_VENDOR);
                if P <> nil then GLVendor := Trim(StrPas(P)) else GLVendor := '';
                P := glGetString(GL_RENDERER);
                if P <> nil then GLRenderer := Trim(StrPas(P)) else GLRenderer := '';
                P := glGetString(GL_VERSION);
                if P <> nil then GLVersion := Trim(StrPas(P)) else GLVersion := '';
                Acceleration := Byte(FallbackCtx.Acceleration);
                OpenGLAvailable := True;
                if DedicatedVideoMemory <= 0 then
                begin
                  GlVRAM := QueryActiveGLVideoMemoryBytes;
                  if GlVRAM > 0 then
                    DedicatedVideoMemory := GlVRAM;
                end;
              finally
                FallbackCtx.Deactivate;
              end;
            end;
          end;
        end;
      end;
    except
    end;
    if Assigned(FallbackCtx) then
      try FallbackCtx.Free; except end;
    if (FallbackWnd <> 0) and (FallbackDC <> 0) then
      ReleaseDC(FallbackWnd, FallbackDC);
    if FallbackWnd <> 0 then
      DestroyWindow(FallbackWnd);
  end;
  if DedicatedVideoMemory <= 0 then
    DedicatedVideoMemory := cMinFallbackVRAMBytes;
{$ENDIF}
{$ENDIF}
end;
{ @end $8D2618 }

{$IFDEF CPUX86_64}
function TXHardwareInfo.GetVideoMemoryMB: Int64;
begin
  if DedicatedVideoMemory > 0 then
    Result := DedicatedVideoMemory div (1024 * 1024)
  else
    Result := 4096;
end;
{$ENDIF}

{ @routine $8D2758 TXHardwareInfo_GetGLFBOSupport }
function TXHardwareInfo.GetGLFBOSupport: Boolean;
begin
  Result := GL_EXT_framebuffer_object;
end;
{ @end $8D2758 }

{ @routine $8D2760 TXHardwareInfo_GetGLSLSupport }
function TXHardwareInfo.GetGLSLSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;
{ @end $8D2760 }

{ @routine $8D2784 TXHardwareInfo_GetGLShadowSupport }
function TXHardwareInfo.GetGLShadowSupport: Boolean;
begin
  Result := GL_ARB_depth_texture and GL_ARB_shadow and GL_ARB_multitexture;
end;
{ @end $8D2784 }

{ @routine $8D27A8 TXHardwareInfo_GetGLShadowAmbientSupport }
function TXHardwareInfo.GetGLShadowAmbientSupport: Boolean;
begin
  Result := GL_ARB_shadow_ambient;
end;
{ @end $8D27A8 }

{ @routine $8D27B0 TXHardwareInfo_GetGLPBufferSupport }
function TXHardwareInfo.GetGLPBufferSupport: Boolean;
begin
  Result := {$IFDEF LINUX}GLX_SGIX_pbuffer{$ELSE}WGL_ARB_pbuffer{$ENDIF};
end;
{ @end $8D27B0 }

{ @routine $8D27B8 TXHardwareInfo_GetGLMultiTextureSupport }
function TXHardwareInfo.GetGLMultiTextureSupport: Boolean;
begin
  Result := GL_ARB_multitexture;
end;
{ @end $8D27B8 }

{ @routine $8D27C0 TXHardwareInfo_GetGLMultiSampleSupport }
function TXHardwareInfo.GetGLMultiSampleSupport: Boolean;
begin
  Result := GL_ARB_multisample;
end;
{ @end $8D27C0 }

{ @routine $8D27C8 TXHardwareInfo_GetGLTextureCompressionS3TCSupport }
function TXHardwareInfo.GetGLTextureCompressionS3TCSupport: Boolean;
begin
  Result := GL_EXT_texture_compression_s3tc;
end;
{ @end $8D27C8 }

{ @routine $8D280C TXHardwareInfo_SaveToFile }
procedure TXHardwareInfo.SaveToFile(const FileName: AnsiString);
const
  AccelerationNames: array[0..2] of AnsiString = ('chaUnknown', 'chaHardware', 'chaSoftware'); // @addr $8FB90C
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
{$IFNDEF LINUX}{$IFDEF CPUX86_64}
  TotalPhys32: LongWord;
{$ENDIF}{$ENDIF}
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    try
      Node := Parser.AddSection(nil, '', '', '');
      Version := '2.0';
      Node.WriteAsString('Version', Version);
      Node.WriteAsBoolean('MMX', MMX);
      Node.WriteAsBoolean('SSE', SSE);
      Node.WriteAsBoolean('SSE2', SSE2);
      Node.WriteAsBoolean('SSE3', SSE3);
      Node.WriteAsBoolean('SSE4', SSE4);
      Node.WriteAsBoolean('HTT', HTT);
      Node.WriteAsBoolean('AMDMMX', AMDMMX);
      Node.WriteAsBoolean('_3DNow', AMD_3DNow);
      Node.WriteAsBoolean('_3DNow2', AMD_3DNow2);
      Node.WriteAsLongWord('MaxMhz', MaxMhz);
      Node.WriteAsLongWord('CurrentMhz', CurrentMhz);
      Node.WriteAsLongWord('NumLogicalProc', NumLogicalProc);
      Node.WriteAsLongWord('NumCores', NumCores);
      {$IFNDEF LINUX}
      {$IFDEF CPUX86_64}
      if TotalPhysicalMemory < 0 then
        TotalPhys32 := 0
      else if TotalPhysicalMemory > High(LongWord) then
        TotalPhys32 := High(LongWord)
      else
        TotalPhys32 := LongWord(TotalPhysicalMemory);
      Node.WriteAsLongWord('dwTotalPhys', TotalPhys32);
      {$ELSE}
      Node.WriteAsLongWord('dwTotalPhys', TotalPhysicalMemory);
      {$ENDIF}
      {$ENDIF}
      Node.WriteAsString('GLVendor', GLVendor);
      Node.WriteAsString('GLRenderer', GLRenderer);
      Node.WriteAsString('GLVersion', GLVersion);
      Node.WriteAsBoolean('GLFBOSupport', GetGLFBOSupport);
      Node.WriteAsBoolean('GLSLSupport', GetGLSLSupport);
      Node.WriteAsBoolean('GLShadowSupport', GetGLShadowSupport);
      Node.WriteAsBoolean('GLShadowAmbientSupport', GetGLShadowAmbientSupport);
      Node.WriteAsBoolean('GLPBufferSupport', GetGLPBufferSupport);
      Node.WriteAsBoolean('GLMultitextureSupport', GetGLMultiTextureSupport);
      Node.WriteAsBoolean('GLMultisampleSupport', GetGLMultiSampleSupport);
      Node.WriteAsBoolean('GLTextureCompressionS3TCSupport', GetGLTextureCompressionS3TCSupport);
      if Acceleration <= High(AccelerationNames) then
        Node.WriteAsString('Acceleration', AccelerationNames[Acceleration])
      else
        Node.WriteAsString('Acceleration', AccelerationNames[0]);
      if (gAdapter_Vendor >= Low(TVendorIdentifier)) and (gAdapter_Vendor <= High(cTVendorIdentifierName)) then
        Node.WriteAsString('AdapterVendor', cTVendorIdentifierName[gAdapter_Vendor]);
      Node.WriteAsWord('AdapterProduct', gAdapter_Product);
      Node.WriteAsWord('AdapterVersion', gAdapter_Version);
      Node.WriteAsWord('AdapterSubVersion', gAdapter_SubVersion);
      Node.WriteAsWord('AdapterBuild', gAdapter_Build);
      Node.WriteAsLongWord('AdapterSubVersionBuild', gAdapter_SubVersionBuild);
      Node.WriteAsString('AdapterDriver', gAdapter_Driver);
      Node.WriteAsString('AdapterDescription', gAdapter_Description);
      Node.WriteAsString('AdapterDeviceName', gAdapter_DeviceName);
      Node.WriteAsWord('AdapterVendorId', gAdapter_VendorID);
      Node.WriteAsWord('AdapterDeviceId', gAdapter_DeviceID);
      Node.WriteAsWord('AdapterSubSysId', gAdapter_SubSysID);
      Node.WriteAsWord('AdapterRevision', gAdapter_Revision);
      Node.WriteAsWord('AdapterWHQLLevel', gAdapter_WHQLLevel);
      {$IFDEF CPUX86_64}
      Node.WriteAsLongWord('DedicatedVideoMemoryMB', LongWord(GetVideoMemoryMB));
      {$ENDIF}
      Parser.SaveToFile(FileName);
    finally
      Parser.Free;
    end;
  end;
end;
{ @end $8D280C }

{ @routine $8D2F14 TXHardwareInfo_CompareFromFile }
function TXHardwareInfo.CompareFromFile(const FileName: AnsiString): Boolean;
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Result := False;
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    try
      if Parser.LoadFromFile(FileName) then
      begin
        Node := Parser.GetSection(0);
        if Node <> nil then
        begin
          Result := True;
          Version := Node.ReadAsString('Version', '');
        end;
      end;
    finally
      Parser.Free;
    end;
  end;
end;
{ @end $8D2F14 }

{$IFNDEF LINUX}
{ @routine $8D2FCC LoadAdapterInformation }
procedure LoadAdapterInformation;
var
  D3D: IDirect3D9;
  Adapter: TD3DAdapterIdentifier9;
  Status: HResult;
  VendorIndex: TVendorIdentifier;
  Index: Integer;
begin
  if not gAdapter_Loaded then
  begin
    D3D := nil;
    FillChar(Adapter, SizeOf(Adapter), 0);
    try
      try
        {$IFDEF CPUX86_64}
        D3D := Direct3DCreate9(32);
        if D3D = nil then
          D3D := Direct3DCreate9($80000020);
        {$ELSE}
        D3D := Direct3DCreate9($80000020);
        {$ENDIF}
        if D3D <> nil then
        begin
          Status := D3D.GetAdapterIdentifier(0, 0, Adapter);
          if not Failed(Status) then
          with Adapter do
          begin
            for VendorIndex := Low(cTVendorIdentifier) to High(cTVendorIdentifier) do
              if cTVendorIdentifier[VendorIndex] = VendorId then
              begin
                gAdapter_Vendor := VendorIndex;
                gAdapter_Identified := True;
                Break;
              end;

            gAdapter_Product := HiWord(Int64Rec(DriverVersion).Hi);
            gAdapter_Version := Word(Int64Rec(DriverVersion).Hi);
            gAdapter_SubVersion := HiWord(Int64Rec(DriverVersion).Lo);
            gAdapter_Build := Word(Int64Rec(DriverVersion).Lo);

            Index := 0;
            gAdapter_Driver := '';
            while (Index < SizeOf(Driver)) and (Byte(Driver[Index]) <> 0) do
            begin
              gAdapter_Driver := gAdapter_Driver + Driver[Index];
              Inc(Index);
            end;
            Index := 0;
            gAdapter_Description := '';
            while (Index < SizeOf(Description)) and (Byte(Description[Index]) <> 0) do
            begin
              gAdapter_Description := gAdapter_Description + Description[Index];
              Inc(Index);
            end;
            Index := 0;
            gAdapter_DeviceName := '';
            while (Index < SizeOf(DeviceName)) and (Byte(DeviceName[Index]) <> 0) do
            begin
              gAdapter_DeviceName := gAdapter_DeviceName + DeviceName[Index];
              Inc(Index);
            end;

            gAdapter_VendorID := Word(VendorId);
            gAdapter_DeviceID := Word(DeviceId);
            gAdapter_SubSysID := Word(SubSysId);
            gAdapter_Revision := Word(Revision);
            gAdapter_WHQLLevel := Word(WHQLLevel);
            gAdapter_SubVersionBuild := StrToIntDef(IntToStr(gAdapter_SubVersion) + IntToStr(gAdapter_Build), gAdapter_Build);
          end;
        end;
      except
        { Keep startup safe if Direct3D9 is unavailable or fails }
      end;
    finally
      D3D := nil;
      {$IFDEF CPUX86_64}
      try
        QueryDXGIAdapterInfo(gAdapter_DedicatedVRAMBytes, True);
      except
      end;
      {$ENDIF}
      gAdapter_Loaded := True;
    end;
  end;
end;
{ @end $8D2FCC }
{$ENDIF}

// @unit-initialization $8D32D4
// @unit-finalization $8D328C
{$IFNDEF LINUX}
initialization
  LoadAdapterInformation;
{$ENDIF}
end.
