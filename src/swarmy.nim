## Public interface to your library.

import std/[os, strutils]

# entrypoint for the swarmy library for programs to use.
# this is the main module that programs should import.

type
  Comm* = object
    rank*: int
    size*: int

var worldComm*: Comm

proc init*() =
  ## Initialize the Swarmy environment.
  ## Reads rank and size from environment variables SWARMY_RANK and SWARMY_SIZE.
  ## Defaults to rank 0, size 1 if not set.
  let rank = parseInt(getEnv("SWARMY_RANK", "0"))
  let size = parseInt(getEnv("SWARMY_SIZE", "1"))
  worldComm = Comm(rank: rank, size: size)

proc finalize*() =
  ## Finalize the Swarmy environment.
  discard

proc commSize*(comm: Comm): int =
  ## Get the size of the communicator.
  comm.size

proc commRank*(comm: Comm): int =
  ## Get the rank of the current process/thread.
  comm.rank
