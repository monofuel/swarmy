# Swarmy

WARNING: very experimental and very work in progress!

- nim-first MPI like library for distributed computing

- designed for use with:
  - npsh https://gitea.solution-nine.monofuel.dev/monofuel/npsh (distributed shell)
  - hippo https://gitea.solution-nine.monofuel.dev/monofuel/hippo (GPU programming library)


- [x] implement basic MPI for multithreading on a single host
- [ ] implement basic MPI for distributed computing with npsh on remote hosts

- npsh and ~/.npsh will be assumed as the default hostfile.
  - in the future we could allow for job schedulers.

- npsh changes
  - [ ] `--env` arguments to support setting env vars for the remote processes
    - eg: npsh --env "SWARMY_RANK=0; SWARMY_SIZE=4" nim r examples/hello_swarmy_npsh.nim
    - under the hood: ssh host "KEY=VAL; KEY2=VAL2; command"
  - [ ] some way for npsh to query based on tags. eg: gpu type, # of cpus, amount of ram.
  - [ ] npsh custom tags - eg: cpu count, ram amount, gpu count, gpu types, gpu vendor, etc
