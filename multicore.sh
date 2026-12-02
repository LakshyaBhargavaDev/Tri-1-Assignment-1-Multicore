#Define function counter
counter() {
  for x in {1..100000}; do
    count=$((count + 1))
    count=$((count % 2))
  done
}

#Export to child process
export -f counter

#make flags
while getopts "up" core; do
  case "$core" in
  u)
    taskset -c 0 bash -c 'counter' 
    taskset -c 0 bash -c 'counter'
    ;;
  p)
    taskset -c 0 bash -c 'counter' &
    taskset -c 1 bash -c 'counter'
    wait
    ;;
  esac
done
