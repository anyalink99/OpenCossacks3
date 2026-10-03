unit OSWApplicationFileIO;
// Native call ABI only. The virtual-filesystem implementation is not recovered.
// The third parameter's meaning is not yet proven; retain its Boolean ABI.
interface
uses Classes;
function CreateFileStream(const FileName: AnsiString; Mode: Word; Option: Boolean = False): TStream; // @addr $004C32FC
implementation
end.
