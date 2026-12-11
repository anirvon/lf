# lf

`lf` lists every sub-directory of a directory with the time it was last
modified, the disk space it uses and the number of files it contains.

```
$ lf projects

Total size: 143M
Current date and time: 12-10-2026 21:43:46
_______________________________________________________________________________________________________________________________
Directory                               |       Date and time of last modification|                  Size|      Number of files
________________________________________|_________________________________________|______________________|_____________________
projects/.cache                         |                      08-09-2026 08:00:45|                  300K|                    1
projects/analysis                       |                      03-14-2026 09:26:53|                  176K|                   14
projects/data                           |                      11-02-2025 17:40:12|                  136M|                    4
projects/plots                          |                      06-21-2026 22:05:31|                  4.4M|                   25
projects/thesis                         |                      12-01-2026 11:15:08|                  2.1M|                   39
‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
```

It is a single bash script. There is nothing to compile, and it does not care
where it is stored.

## Usage

```
lf              list the sub-directories of the current directory
lf DIR          list the sub-directories of DIR
lf --version    print the version number and exit (also: -V, -v, --v)
```

- Sizes are disk usage, as `du -sh` reports it. A file with several hard links
  is counted once.
- The file count is the number of regular files anywhere below the
  sub-directory.
- Hidden sub-directories are listed too.
- The whole table is printed at once, when all the numbers are ready. On a
  large or slow disk there is a wait first.
- Several `find` processes walk the tree in parallel. `LF_JOBS` sets how many
  (default: 8, or the number of cores if there are fewer), for example
  `LF_JOBS=2 lf DIR`.

## Install

Clone this repository, or download and extract it, then do one of these:

- run it where it is: `./lf`
- add the folder to your `PATH`
- run `make install`, which links it into `~/.local/bin` and tells you if that
  folder is not on your `PATH`. `make uninstall` removes the link.

If `./lf` says "Permission denied", the copy lost its executable permission on
the way: run `make` or `chmod +x lf`.

`make install` never overwrites a file that is not a link, so an unrelated
program that is also called `lf` is left alone.

## Requirements

Linux with bash 4.2 or newer and the GNU versions of `find`, `xargs`, `sort`
and `numfmt`, plus `awk`. These are part of any mainstream Linux distribution.
It is not written for macOS or BusyBox.

## The original script

`old/list_files.sh` is the first version of this tool. It prints the same
table, but walks the whole tree three times and starts several programs per
sub-directory, so it is slower. It is kept for reference and is not needed to
run `lf`.

## License

MIT, see [LICENSE](LICENSE).
