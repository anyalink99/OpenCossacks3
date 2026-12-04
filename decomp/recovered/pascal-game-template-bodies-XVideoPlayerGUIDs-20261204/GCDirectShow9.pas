unit GCDirectShow9;
{ The six DirectShow GUIDs the video player uses, as TGUID typed constants; the native unit is DirectShow9
  (PACKAGEINFO; the GC prefix is the builder's companion-unit convention for imported-data cell reads). The identifiers are the DirectShow SDK names of these GUID values; the declaration order is the
  native placement (0x8FB8AC..0x8FB90B), proved by the compile. }
interface
const
  IID_IGraphBuilder: TGUID = '{56A868A9-0AD4-11CE-B03A-0020AF0BA770}';
  IID_IMediaControl: TGUID = '{56A868B1-0AD4-11CE-B03A-0020AF0BA770}';
  IID_IMediaPosition: TGUID = '{56A868B2-0AD4-11CE-B03A-0020AF0BA770}';
  IID_IVideoWindow: TGUID = '{56A868B4-0AD4-11CE-B03A-0020AF0BA770}';
  IID_IBasicVideo: TGUID = '{56A868B5-0AD4-11CE-B03A-0020AF0BA770}';
  CLSID_FilterGraph: TGUID = '{E436EBB3-524F-11CE-9F53-0020AF0BA770}';
implementation
end.
