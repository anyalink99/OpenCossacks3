# Installed map/replay entries

Only these eleven complete bodies are installed. Native callees/facades and VMTs are excluded.

| Native VA | Pascal symbol | Full bytes | Indexed bytes |
| --- | --- | ---: | ---: |
| `0040BD3C` | `C3MapNative.NativeLowerCase` | 80 | 80 |
| `00685C6C` | `C3MapTags.RecordCustomBeginTagObject` | 198 | 198 |
| `0071228C` | `C3MapIO.TXMapIOView.SaveMapFile` | 443 | 424 |
| `00712448` | `C3MapIO.TXMapIOView.SaveMapStream` | 790 | 776 |
| `007128A4` | `C3MapIO.TXMapIOView.SaveMapState` | 1226 | 1212 |
| `00714270` | `C3MapIO.TXMapIOView.LoadMapFile` | 590 | 566 |
| `00714660` | `C3MapIO.TXMapIOView.WriteReplayContainer` | 599 | 573 |
| `00846A44` | `C3MapNative.ReadNativeString` | 65 | 65 |
| `00846A88` | `C3MapNative.WriteNativeString` | 113 | 113 |
| `00846B40` | `C3MapNative.FindNativeSection` | 197 | 181 |
| `00846C40` | `C3MapNative.SkipNativeSection` | 386 | 369 |

## Remaining root

- `00714940`: full map loader, 5,317 native bytes / four finally frames. Object graph, compatibility, scene/cache and GUI reconstruction remain native. Its native bounds and CFG are not source credit.

Other retained child serializers and class constructors are listed explicitly in `bindings.json` and the frozen proof.
