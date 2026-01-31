import swarmy

proc main() =
  # Initialize the Swarmy environment
  swarmy.init()

  # Get the number of processes
  let worldSize = swarmy.commSize(swarmy.worldComm)

  # Get the rank of the process
  let worldRank = swarmy.commRank(swarmy.worldComm)

  # Print a hello message from each process
  echo "Hello from process ", worldRank, " out of ", worldSize, "!"

  # Finalize the Swarmy environment
  swarmy.finalize()

when isMainModule:
  main()
