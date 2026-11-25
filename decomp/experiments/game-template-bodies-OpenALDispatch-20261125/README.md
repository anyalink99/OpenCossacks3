# OpenAL loader and extension lookup

LoadOpenAL takes a managed ANSI path, replaces the stored module handle and resolves 89 OpenAL and ALC entry points. It first obtains alGetProcAddress from Windows. ResolveExport asks this extension resolver for each name and falls back to the Windows export table if the resolver is absent or returns nil. Export pointers are borrowed while their module stays loaded. Codec consumers and Windows imports remain native dependencies. The original loader suppresses exceptions and reports success after a library has loaded even if an individual entry is absent.

Edit OpenALDispatch.pas and follow the source-edit and full image workflow in CONTRIBUTING.md. Fresh Pascal compilation, MAP, full CFG and relocation replay verify the baseline. Edited behavior in a running game remains pending.
