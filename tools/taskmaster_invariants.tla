------------------------------ MODULE taskmaster_invariants ------------------------------
EXTENDS Naturals, Sequences

CONSTANTS Tags, Tasks

VARIABLES tagTasks, deps
(*
  tagTasks: function Tags -> SUBSET Tasks
  deps: function Tasks -> SUBSET Tasks (dependencies per task id)
*)

Init ==
  /\ tagTasks \in [Tags -> SUBSET Tasks]
  /\ deps \in [Tasks -> SUBSET Tasks]

NoCrossTagDeps ==
  \A t1 \in Tasks:
    \A t2 \in deps[t1]:
      \E tag \in Tags: /\ t1 \in tagTasks[tag] /\ t2 \in tagTasks[tag]

Next == UNCHANGED << tagTasks, deps >>

Spec == Init /\ []Next
THEOREM Spec => []NoCrossTagDeps
=========================================================================================
