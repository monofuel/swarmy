# nim r src/swarmy_run.nim -np 8 examples/hello_swarmy
import os, strutils, swarmy

proc main() =
  swarmy.init()

  # Fallback to env vars (set by launcher) or defaults
  let worldRank = parseInt(getEnv("SWARMY_RANK", "0"))
  let worldSize = parseInt(getEnv("SWARMY_SIZE", "1"))

  # Override with comm queries if swarmy supports native discovery
  # let worldSize = swarmy.commSize(swarmy.worldComm)
  # let worldRank = swarmy.commRank(swarmy.worldComm)

  echo "Hello from process ", worldRank, " out of ", worldSize, "!"

  swarmy.finalize()

when isMainModule:
  main()
