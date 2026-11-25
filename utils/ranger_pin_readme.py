from ranger.container.directory import Directory

_orig_sort = Directory.sort

def _sort_with_readme_first(self):
    _orig_sort(self)
    if not self.files:
        return
    if self.settings.sort_directories_first:
        dirs = [f for f in self.files if f.is_directory]
        readme = [f for f in self.files if not f.is_directory and f.basename.lower() == "readme.md"]
        others = [f for f in self.files if not f.is_directory and f.basename.lower() != "readme.md"]
        self.files = dirs + readme + others
    else:
        readme = [f for f in self.files if f.basename.lower() == "readme.md"]
        others = [f for f in self.files if f.basename.lower() != "readme.md"]
        self.files = readme + others

Directory.sort = _sort_with_readme_first
