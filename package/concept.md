Something that is similar to cmake (don't worry about the python syntax highlighting)

```py
# This is equivalent to the main.py file, but only for the main pack

# Set a varaible for the version of the pack
set(project_version "1.2.3")

# Create a new datapack target called Bedwars
create_pack(Bedwars)
# Set the description of the datapack
set_description(Bedwars "Bedwars in Vanilla Minecraft by JuNi & DM8AT")
# Set the input directory
set_source(Bedwars Bedwars/)
# Set all version ranges to compile to
# (whitespaces are ignored and a range is min version, dash '-', max version)
set_version_ranges(Bedwars "1.21.6 - 1.21.10" "1.21.11 - 26.3")
# Set the name of the resulting zip file
# The '%' indicates that the value is evaluated for each version range
#  ('version' is a builtin variable [name not set in stone yet] that changes, depending on the current compile target, but is unset otherwise)
# The '$' indicates that the value is static (not changing between different permutations)
set_output(Bedwars 'Bedwars_%(version)_$(project_version).zip')
```