## Public interface to your library.

import swarmy/common

# entrypoint for the swarmy library for programs to use.
# this is the main module that programs should import.

type
  Comm* = object
    rank: int
    size: int

proc init() =
  echo "TODO init"

proc finalize() =
  echo "TODO finalize"

proc commSize(comm: Comm) =
  echo "TODO commSize"
