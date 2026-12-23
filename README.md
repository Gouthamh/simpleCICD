# simpleCICD

The CI/CD workflow runs on pushes and can also be started manually from the
GitHub Actions tab. It calls two reusable workflows:

1. **Build** builds `myfirstimage`, saves it as a Docker image archive, and
   uploads the archive as the `docker-image` workflow artifact.
2. **Deploy** downloads and loads that artifact, replaces only the container
   named `myfirstcontainer`, and checks that it responds on port 80.

Both jobs run on GitHub-hosted Ubuntu runners. The deployment is a temporary
demonstration: the runner and container are discarded after the job finishes.
For a persistent deployment, configure a trusted self-hosted runner on the
Docker server and change the deploy job's `runs-on` accordingly. The Docker
daemon must be accessible to the runner and port 80 must be available.

The deploy workflow expects the `docker-image` artifact to have been uploaded
earlier in the same workflow run, as in the supplied CI/CD workflow.