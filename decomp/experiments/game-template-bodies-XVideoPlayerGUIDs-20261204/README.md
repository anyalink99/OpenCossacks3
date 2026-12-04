# Source revision: the video player open routine with its DirectShow GUIDs as TGUID typed constants

No byte credit. The accepted row 0x8D1F24 (round 131, 406 B, `GB008D1F24.TX.sub_008D1F24`, IDR
`XVideoPlayer.sub_008D1F24`) moves into the revision layer
[pascal-game-template-bodies-XVideoPlayerGUIDs-20261204](../../recovered/pascal-game-template-bodies-XVideoPlayerGUIDs-20261204/README.md)
whose unit is XVideoPlayer (PACKAGEINFO/IDR). The round declared the six GUIDs 0x8FB8AC..0x8FB90B as `dep_<VA>: TGUID`
variables of its companion unit; the revision declares them as TGUID typed constants named by the DirectShow SDK
identifiers of these values (IID_IGraphBuilder, IID_IMediaControl, IID_IMediaPosition, IID_IVideoWindow,
IID_IBasicVideo, CLSID_FilterGraph) in the companion unit GCDirectShow9 (native unit DirectShow9; the GC prefix is the
round builder's companion-unit convention for imported-data cell reads). The builder is round 315's with the names changed;
verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/406. Purpose: the GUID table through the IG13
cell route. Behavior and source-edit tests: pending.
