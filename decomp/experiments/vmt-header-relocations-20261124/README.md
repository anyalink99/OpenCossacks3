# Relocations for Delphi VMT header fields

The named negative offsets come from the Delphi 7 System unit. Each accepted non-null field is independently checked through its class self-pointer, its parent indirection, a class-name ShortString, a managed-field/type descriptor, a published-method table count or a runtime method entrypoint. The HIGHLOW word is calculated from the class address and the declared field offset. A separate physical-placement map locates the emitted word in the native relocation directory.

Run headers.py under the package claim to verify the semantic selection. The composed-relocations-20261124 module installs these 12,836 words and challenges their union with the earlier relocation owners. No target method, object header or data-table bytes are counted by this package.
