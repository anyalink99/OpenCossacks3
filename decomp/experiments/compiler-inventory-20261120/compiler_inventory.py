"""Canonical-build input inventory using cache54's existing scan boundaries."""
from pathlib import Path


def compiler(inputs, project, settings, tool_scan):
    """Reuse pin locations, never a validated job or a source inventory."""
    project = Path(project).resolve()
    src = inputs.resolve(project, settings.get('source_directory', 'pascal'))
    if not src.is_relative_to(project):
        raise inputs.Unsupported('External Pascal source directory')
    for row in settings.get('sources', []):
        path = inputs.resolve(project, row['path'])
        if not path.is_relative_to(project) or 'build' in path.relative_to(project).parts:
            raise inputs.Unsupported('External/generated declared input')
    source, generated = inputs.source_inventory(project, settings)

    if tool_scan is None:
        tool_scan = {}
    resolved = tool_scan.setdefault('_resolved', {})
    project_name = str(project)

    def dependency(name):
        key = (project_name, name)
        if key not in resolved:
            resolved[key] = inputs.resolve(project, name)
        return resolved[key]

    tool = dependency(settings['compiler'])
    library = dependency(settings['library_directory'])
    folders = (tool.parent, library)
    for folder in (tool.parent, src):
        for config in folder.glob('*.cfg'):
            if config.read_bytes().strip():
                raise inputs.Unsupported('Unmodelled compiler configuration file: ' + str(config))

    inventories = []
    for folder in folders:
        key = str(folder)
        if key not in tool_scan:
            tool_scan[key] = inputs.files(folder)
        inventories.append(tool_scan[key])

    # Store only path spellings and positions within the two inventories.
    # Preserve lookup order for overlapping roots and read outside files afresh.
    locations = tool_scan.setdefault(('pin-locations', project_name, *map(str, folders)), {})

    def lookup(name):
        if name not in locations:
            path = dependency(name)
            slots = tuple((i, path.relative_to(folder).as_posix())
                          for i, folder in enumerate(folders) if path.is_relative_to(folder))
            locations[name] = (str(path), slots)
        path_name, slots = locations[name]
        for index, relative in slots:
            inventory = inventories[index]
            if relative in inventory:
                return path_name, inventory[relative]
        return path_name, inputs.SHA(Path(path_name).read_bytes())

    tools = dict(compiler_directory=inventories[0], library_directory=inventories[1])
    for row in settings.get('libraries', []) + settings.get('compiler_support', []):
        name, actual = lookup(row['path'])
        if actual != row['sha256']:
            raise ValueError('Pinned compiler input changed')
        tools[name] = actual
    if lookup(settings['compiler'])[1] != settings['compiler_sha256']:
        raise ValueError('Pinned compiler changed')
    effective = {k: v for k, v in settings.items()
                 if k not in ('functions', 'skipped', 'claim', 'sources', 'origin', 'module')}
    return dict(project=project_name, directory=str(src), settings=effective, sources=source,
                tools=tools, generated_outputs=sorted(p.relative_to(project).as_posix() for p in generated))
