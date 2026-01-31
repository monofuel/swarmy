# swarmy run is like mpirun
# nim r src/swarmy_run.nim --hosts mjolnir,high-steel --command "nim r examples/hello_swarmy.nim"

# TODO

when isMainModule:
  echo "TODO do the stuff"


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

# import os, osproc, strutils, sequtils

# proc main() =
#   # Parse args (simplified; use argparse or similar for real)
#   var np = 4  # Default -np
#   var hostfile = "machines"
#   var program = paramStr(paramCount())  # Last arg is the program to run
#   for i in 1..<paramCount():
#     let arg = paramStr(i)
#     if arg.startsWith("-np"): np = parseInt(paramStr(i+1))
#     elif arg.startsWith("-hostfile"): hostfile = paramStr(i+1)

#   # Read hostfile: [host] or [host slots=N]
#   var hosts: seq[tuple[host: string, slots: int]] = @[]
#   for line in lines(hostfile):
#     let parts = line.split()
#     let host = parts[0]
#     var slots = 1
#     if parts.len > 1 and parts[1].startsWith("slots="): slots = parseInt(parts[1].split('=')[1])
#     hosts.add((host, slots))

#   # Assign ranks across hosts (simple round-robin for now)
#   var rank = 0
#   for (host, slots) in hosts:
#     for _ in 0..<slots:
#       if rank >= np: break
#       # Set env vars and launch via SSH
#       let cmd = "ssh " & host & " 'SWARMY_RANK=" & $rank & " SWARMY_SIZE=" & $np &
#                 " " & program & " " & join(commandLineParams()[3..^1], " ") & "'"
#       discard execCmd(cmd)  # Run in background? Use startProc for async if needed
#       rank.inc

# when isMainModule:
#   main()
