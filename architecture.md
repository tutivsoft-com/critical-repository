# Repository structure

[critical-repository](https://github.com/tutivsoft-com/critical-repository) contains reference material and repository metadata. There is no application build descriptor, graphical interface or server.

The [entry point](start.sh) reads [VERSION](VERSION) relative to its own directory and prints a short guide. It needs Bash and standard shell utilities. It does not read the reference material or make network requests.

The [manifest](rahul_manifest.yaml) records current metadata at the top. The dated section preserves the October 2026 inventory.
