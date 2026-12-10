# Solaris 7 SPARC testing

Built sed 4.10 with GCC 15.3 using the checksum-pinned source archive. Installed the exact release package on an emulated SPARCstation 4 with Solaris 7 and dependency checks enabled. Package integrity passed `pkgchk SSTsed`.

The installed program made the expected substitution on a two-line input.
