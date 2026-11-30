unit GB006109B4_G1;
{ _Unit315 script binding: lists the Win32_VideoController instances through WMI into a node tree }
interface
uses ActiveX, Variants;
type
  TNode = class(TObject)
    function dep_00895430(const S: string): TNode;
    procedure dep_008971C4(const N: string; const V: string);
  end;
function dep_006068EC(const ClassName: string): IDispatch; {ComObj.CreateOleObject}
function dep_00421B78(pvReserved: Pointer): HResult; stdcall; {ole32.CoInitialize}
procedure dep_00421B80; stdcall; {ole32.CoUninitialize}
procedure GetVideoControllers(Data: Pointer); stdcall;
implementation
function TNode.dep_00895430(const S: string): TNode; begin Result := nil; end;
procedure TNode.dep_008971C4(const N: string; const V: string); begin end;
function dep_006068EC(const ClassName: string): IDispatch; begin Result := nil; end;
function dep_00421B78(pvReserved: Pointer): HResult; begin Result := 0; end;
procedure dep_00421B80; begin end;
procedure GetVideoControllers(Data: Pointer); stdcall;
const
  wbemFlagForwardOnly = $00000020;
var
  oEnum: IEnumVariant;
  iValue: LongWord;
  FSWbemLocator, FWMIService, FWbemObjectSet, FWbemObject: OleVariant;
  Root, Item: TNode;
begin
  try
    dep_00421B78(nil);
    try
      Root := TNode(Data);
      FSWbemLocator := dep_006068EC('WbemScripting.SWbemLocator');
      FWMIService := FSWbemLocator.ConnectServer('localhost', 'root\CIMV2', '', '');
      FWbemObjectSet := FWMIService.ExecQuery('SELECT Name,DeviceID,PNPDeviceID,AdapterRAM,Availability,Status,ConfigManagerErrorCode,DriverDate,DriverVersion,InstalledDisplayDrivers,VideoProcessor FROM Win32_VideoController', 'WQL', wbemFlagForwardOnly);
      oEnum := IUnknown(FWbemObjectSet._NewEnum) as IEnumVariant;
      while oEnum.Next(1, FWbemObject, iValue) = 0 do
      begin
        Item := Root.dep_00895430('*');
        Item.dep_008971C4('Name', string(FWbemObject.Name));
        Item.dep_008971C4('DeviceID', string(FWbemObject.DeviceID));
        Item.dep_008971C4('PNPDeviceID', string(FWbemObject.PNPDeviceID));
        Item.dep_008971C4('AdapterRAM', string(FWbemObject.AdapterRAM));
        Item.dep_008971C4('Availability', string(FWbemObject.Availability));
        Item.dep_008971C4('Status', string(FWbemObject.Status));
        Item.dep_008971C4('ConfigManagerErrorCode', string(FWbemObject.ConfigManagerErrorCode));
        Item.dep_008971C4('DriverDate', string(FWbemObject.DriverDate));
        Item.dep_008971C4('DriverVersion', string(FWbemObject.DriverVersion));
        Item.dep_008971C4('InstalledDisplayDrivers', string(FWbemObject.InstalledDisplayDrivers));
        Item.dep_008971C4('VideoProcessor', string(FWbemObject.VideoProcessor));
        FWbemObject := Unassigned;
      end;
    finally
      dep_00421B80;
    end;
  except
  end;
end;
end.
