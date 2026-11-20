"""Reuse the last successful parse for identical immutable image bytes."""
from types import SimpleNamespace


class LastParsedImage:
    def __init__(self, parse):
        self.parse = parse
        self.entry = None

    def __call__(self, data):
        if type(data) is not bytes:
            return self.parse(data)
        if self.entry is not None and data == self.entry[0]:
            return self.entry[1]
        self.entry = None
        image = self.parse(data)
        self.entry = (data, image)
        return image


def compiler_for_build(backend, parse, compile_pascal=None):
    """Keep the cache inside this compiler instance and leave legacy globals intact."""
    legacy = SimpleNamespace(compile_pascal=backend.legacy.compile_pascal,
                             load_pe=LastParsedImage(parse))
    compiler = backend.compile_pascal if compile_pascal is None else compile_pascal
    return backend.clone(compiler, dict(vars(backend), legacy=legacy))
