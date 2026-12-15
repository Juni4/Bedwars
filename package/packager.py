import os
import sys
import json
import zipfile
import precompiler
from version import Version

class Datapack:

    def __init__(self, name:str|None = None):
        self._compile_version = Version("26.3")
        self._pack_version_min = Version("26.3")
        self._pack_version_max = Version("26.3")
        self._src_dir = None
        self._out_file = name
        self._description = "A minecraft datapack"


    def setCompileVersion(self, ver:str):
        self._compile_version = Version(ver)
        if self._compile_version < self._pack_version_min:
            self._pack_version_min = self._compile_version
        if self._compile_version > self._pack_version_max:
            self._pack_version_max = self._compile_version

    def setPackVersion(self, min_ver:str, max_ver:str|None = None):
        self._pack_version_min = Version(min_ver)
        if max_ver:
            self._pack_version_max = Version(max_ver)
        else:
            self._pack_version_max = Version(min_ver)


    def setDescription(self, desc:str):
        self._description = desc

    def setSrcDir(self, src:str):
        self._src_dir = src

    def setOutFile(self, file:str):
        self._out_file = file


    def package(self):
        if (not self._src_dir or not self._out_file):
            raise Exception("Source and output directory required for packaging datapack")
        with zipfile.ZipFile(self._out_file, 'w', zipfile.ZIP_DEFLATED) as zipf:
            self.__zipdir(zipf)


    def _generatePackMcmeta(self):
        meta = {
            "pack": {
                "description": self._description,
                "pack_format": self._compile_version.toFormat()
            }
        }

        # optional fields #

        if self._pack_version_min != self._pack_version_max:
            # this field is only required if there is a version range and the
            # minimum version is less than 82
            # (also must be absent otherwise)
            if self._pack_version_min.toFormat() < 82:
                meta["pack"]["supported_formats"] = {
                    "min_inclusive": self._pack_version_min.toFormat(),
                    "max_inclusive": self._pack_version_max.toFormat()
                }
            # pack format range
            meta["pack"]["min_format"] = self._pack_version_min.toFormat()
            meta["pack"]["max_format"] = self._pack_version_max.toFormat()

        #return json.dumps(meta, indent=4)
        return json.dumps(meta) 


    # zips the datapack directory
    def __zipdir(self, ziph:zipfile.ZipFile):
        if not self._src_dir.endswith("/"): self._src_dir += "/"
        # add pack.mcmeta
        ziph.writestr("pack.mcmeta", self._generatePackMcmeta())
        
        # ziph is zipfile handle
        for root, dirs, files in os.walk(self._src_dir):
            for file in files:
                if file.endswith(".md") or file.endswith(".py"): continue


                # trim the file if it is a function
                if file.endswith(".mcfunction"):
                    with open(os.path.join(root, file), "r") as f:
                        lines = f.read().split("\n")
                        output = ""
                        i = -1
                        while (i+1) < len(lines):
                            i += 1
                            l = lines[i]

                            # strip string
                            l = l.strip()

                            # skip comments
                            if l.startswith("# "): continue
                            if l == "": continue

                            # convert multi line commands to single line
                            if l.endswith("\\"):
                                output += l[:-1] # add line without backslash
                            else:
                                output += l + "\n"

                        # second pass for precompiler
                        lines = output.split("\n")
                        output = ""
                        i = -1

                        pre = precompiler.Precompiler()
                        pre.setVar("version::version", str(self._compile_version))

                        while (i+1) < len(lines):
                            i += 1
                            l = lines[i]

                            r = pre.get(l + "\n")

                            if pre.requiresMore():
                                continue

                            output += r

                        # write the file
                        ziph.writestr(os.path.relpath(os.path.join(root[len(self._src_dir):], file)), output)

                elif file.endswith("pack.mcmeta"):
                    pass

                # add the file otherwise
                else:
                    ziph.write(os.path.join(root, file),
                            os.path.relpath(os.path.join(root[len(self._src_dir):], file),
                            os.path.join(self._src_dir, '..')))