## Functions

# Week start review
function weekstart
    echo "=== OVERDUE ==="
    task overdue
    echo ""
    echo "=== DUE THIS WEEK ==="
    task due.before:sunday
    echo ""
    echo "=== BLOCKED ==="
    task blocked
end

# Daily review
function dayreview
    echo "=== TODAY'S TASKS ==="
    task due.before:tomorrow
    echo ""
    echo "=== ToDo ==="
    task +ACTIVE +READY
end

## Aliases
alias tweek='weekstart'
alias ttoday='dayreview'

# Task views
alias tall='task all'
alias tcomp='task completed'
alias tblock='task blocked'
alias tunblock='task unblocked'
alias tover='task overdue'
alias tready='task ready'
alias twait='task waiting'

# Task actions (note: tstart, tstop, tdone are functions below)
alias tmod='task modify'
alias tdel='task delete'
alias tundo='task undo'

# Task filters
alias turgent='task +urgent'
alias tnext='task +next'
alias tinbox='task +inbox'
