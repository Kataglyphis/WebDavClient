# Fixed (2027-01-02, a full runner is retried in a release too)

- A job that got a runner with too little disk starts again by itself in an on-request and in a release run too. There it
  stayed red until somebody started it again, and a release waited for it.
