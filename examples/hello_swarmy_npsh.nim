import os, swarmy

proc main() =
  swarmy.init()
  let rank = parseInt(getEnv("SWARMY_RANK", "0"))
  let size = parseInt(getEnv("SWARMY_SIZE", "1"))
  echo "Hello from rank ", rank, " out of ", size, " on ", getHostname()
  swarmy.finalize()

when isMainModule: main()
