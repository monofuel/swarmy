# swarmy_run - like mpirun for swarmy
# Launches multiple processes with SWARMY_RANK and SWARMY_SIZE environment variables

import os, osproc, strutils, sequtils, strtabs

proc main() =
  var np = 4
  var program = paramStr(paramCount())

  # Parse command line arguments
  for i in 1..<paramCount():
    let arg = paramStr(i)
    if arg.startsWith("-np"):
      np = parseInt(paramStr(i+1))

  # For now, just the program name (no extra args handling)
  if paramCount() < 2:
    echo "Usage: swarmy_run -np <num_processes> <program>"
    quit(1)

  # Launch processes sequentially for now (could be made parallel)
  for rank in 0..<np:
    var env = newStringTable()
    env["SWARMY_RANK"] = $rank
    env["SWARMY_SIZE"] = $np
    let procArgs = if paramCount() > 2: commandLineParams()[2..^1] else: @[]
    let output = execProcess(program, args=procArgs, env=env, options={poUsePath})
    echo output.strip()

when isMainModule:
  main()



# TODO figure out multiple hosts with npsh

# swarmy run is like mpirun
# nim r src/swarmy_run.nim --hosts mjolnir,high-steel --command "nim r examples/hello_swarmy.nim"

# TODO

# TODO I currently don't have a shared filesystem. perhaps I could build file copying into npsh?

# we should use npsh to execute processes on the remote hosts
# npsh has it's own host list that it gets from ~/.npsh, so we do not need to manage hosts or tags but can instead leverage npsh.
# we should also ensure env vars get set
#   maybe npsh should get arguments for passing env vars to the remote processes, eg SWARMY_RANK or SWARMY_SIZE

# monofuel@high-steel ~/D/P/M/npsh (master)> npsh -h
# Usage: npsh [hosts] [options] <command>
#        npsh -a [options] <command>
#        npsh -a --test

# Examples:
#   npsh 0 ls -la                    # Run 'ls -la' on node 0
#   npsh high-steel,solution-nine uptime  # Run 'uptime' on specific hosts
#   npsh -a -p df -h                 # Run 'df -h' on all hosts with prefixed output
#   npsh -a --test                   # Test SSH connectivity to all hosts
#   npsh 0,1 -d ls                   # Dry run: show what would be executed
#   echo 'script' | npsh mjolnir -i bash -s  # Pipe script to bash on single host

# Arguments:
#   hosts: comma-separated list of host names or node IDs (e.g., '0,1' or 'host1,host2')
#   options:
#     -a: run command on all configured hosts
#     -p, --prefix: prefix output with host names
#     -d, --dry-run: show what would be done without executing
#     -i, --stdin: read from stdin and pipe to remote command (single host only)
#     --test: test SSH connectivity by running 'true' command
#     -h, --help: show this help message
#   command: command to run on remote hosts (not required with --test)


# maybe kinda like this?

# import osproc, strutils, sequtils

# proc main() =
#   # Parse args similar to above
#   var np = 4
#   var useAll = false
#   var hosts = ""  # Or read from ~/.npsh if not specified
#   var program = paramStr(paramCount())
#   for i in 1..<paramCount():
#     let arg = paramStr(i)
#     if arg.startsWith("-np"): np = parseInt(paramStr(i+1))
#     elif arg == "-a": useAll = true
#     elif arg.startsWith("-hosts"): hosts = paramStr(i+1)

#   # If using tags (e.g., select GPU hosts), could query npsh for host list first
#   # Hypothetical: let hostList = execProcess("npsh --list-hosts --tag=gpu")

#   var rank = 0
#   # For simplicity, assume we launch one process per host invocation; adjust for slots
#   while rank < np:
#     # Build npsh command: use -a or specific hosts

# TODO I think we should import npsh and use it directly. that would also make it easy to read npsh config and tags.

#     var npshCmd = "npsh "
#     if useAll: npshCmd &= "-a "
#     elif hosts != "": npshCmd &= hosts & " "
#     npshCmd &= "-p "  # Prefix output with host for clarity
#     # Set env vars per rank (assuming npsh supports --env)
#     npshCmd &= "--env \"SWARMY_RANK=" & $rank & ";SWARMY_SIZE=" & $np & "\" "
#     npshCmd &= program & " " & join(commandLineParams()[3..^1], " ")  # Pass extra args

#     discard execCmd(npshCmd)  # Or startProc for parallel launches
#     rank.inc  # In reality, loop over hosts/slots to assign multiple ranks

# when isMainModule: main()
