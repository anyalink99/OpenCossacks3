unit GameUnit119;
{$I oc3.inc}

{ The game's MMSystem import unit (native code 0x512960..0x5129C7): six winmm.dll import thunks (IAT slots
  0x907D9C..0x907DB0) and the unit init counter. Declared here as the same external routines (stdcall, A forms);
  the record types come from FPC's mmsystem unit. }

interface

uses
  Windows, mmsystem;

function mmioStringToFOURCCA(sz: PAnsiChar; uFlags: UINT): FOURCC; stdcall;                       { 0x512960 }
function PlaySoundA(pszSound: PAnsiChar; hmod: HMODULE; fdwSound: DWORD): BOOL; stdcall;           { 0x512968 }
function waveOutClose(hwo: HWAVEOUT): MMRESULT; stdcall;                                          { 0x512970 }
function waveOutOpen(lphWaveOut: LPHWAVEOUT; uDeviceID: UINT; lpFormat: LPWAVEFORMATEX;
  dwCallback, dwInstance: DWORD_PTR; dwFlags: DWORD): MMRESULT; stdcall;                         { 0x512978 }
function waveOutPrepareHeader(hwo: HWAVEOUT; lpWaveOutHdr: LPWAVEHDR; uSize: UINT): MMRESULT; stdcall; { 0x512980 }
function waveOutWrite(hwo: HWAVEOUT; lpWaveOutHdr: LPWAVEHDR; uSize: UINT): MMRESULT; stdcall;     { 0x512988 }

implementation

const
  winmm = 'winmm.dll';

function mmioStringToFOURCCA; external winmm name 'mmioStringToFOURCCA';
function PlaySoundA; external winmm name 'PlaySoundA';
function waveOutClose; external winmm name 'waveOutClose';
function waveOutOpen; external winmm name 'waveOutOpen';
function waveOutPrepareHeader; external winmm name 'waveOutPrepareHeader';
function waveOutWrite; external winmm name 'waveOutWrite';

end.
