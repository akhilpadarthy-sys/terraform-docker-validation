# Terraform and Docker smoke test

**Option 4 · Automated Infrastructure Validation**

Terraform starts Nginx (`web`) and an Alpine container (`test-client`) on the same Docker network. Alpine reaches Nginx by the name `web`. Nginx serves the local `index.html` through a read-only bind mount. Neither container needs a published host port.

The test checks the page content as well as HTTP connectivity. That catches a bad mount that leaves Nginx serving its default page, a mistake that a basic uptime check would miss. The same test can serve as a smoke test in a CI pipeline.

Run these commands from the repository folder in Bash or Git Bash with Terraform and Docker running in Linux-container mode.

```sh
terraform version
docker version
docker ps
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

docker ps
docker network inspect iac-validation
docker exec test-client wget -qO- http://web
sh test.sh
echo "Smoke test exit code: $?"
terraform plan

terraform destroy
```

Save the test output and the second plan before running `destroy`. The test should exit with code 0, the second plan should report no changes, and the destroy output should confirm cleanup.
