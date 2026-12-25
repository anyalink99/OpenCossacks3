unit XHardwareInfo;

interface

type
  TXHardwareInfo = class(TObject)
  private
    FVendor: string; // +4
    FFeatures: array[0..8] of Boolean; // +8
    FNumLogicalProc: Cardinal; // +14
    FNumCores: Cardinal; // +18
    FMaxMhz: Cardinal; // +1C
    FCurrentMhz: Cardinal; // +20
    FTotalPhys: Int64; // +28
    FAvailPhys: Int64; // +30
    FTotalVirtual: Int64; // +38
    FAvailVirtual: Int64; // +40
    FViewer: TObject; // +48
    FGLVendor: string; // +4C
    FGLRenderer: string; // +50
    FGLVersion: string; // +54
    FVersion: string; // +58
    FHardwareAcceleration: Boolean; // +5C
    FAcceleration: Byte; // +5D
  public
    constructor Create; // @00760D58
    destructor Destroy; override; // @00760DAC
    function FBOSupported: Boolean; // @00760F70
    function GLSLSupported: Boolean; // @00760F78
    procedure SaveToFile(const FileName: string); // @00761024
    function LoadFromFile(const FileName: string): Boolean; // @0076172C
    property NumLogicalProc: Cardinal read FNumLogicalProc;
    property NumCores: Cardinal read FNumCores;
    property MaxMhz: Cardinal read FMaxMhz;
    property TotalPhys: Int64 read FTotalPhys;
    property GLRenderer: string read FGLRenderer;
    property Version: string read FVersion;
  end;

implementation

constructor TXHardwareInfo.Create; {@00760D58}
begin
end;

destructor TXHardwareInfo.Destroy; {@00760DAC}
begin
end;

function TXHardwareInfo.FBOSupported: Boolean; {@00760F70}
begin
  Result := False;
end;

function TXHardwareInfo.GLSLSupported: Boolean; {@00760F78}
begin
  Result := False;
end;

procedure TXHardwareInfo.SaveToFile(const FileName: string); {@00761024}
begin
end;

function TXHardwareInfo.LoadFromFile(const FileName: string): Boolean; {@0076172C}
begin
  Result := False;
end;

end.
