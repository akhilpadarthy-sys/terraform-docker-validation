# CI/CD Pipeline Demo

This project builds a custom Nginx image and uses Terraform to deploy it alongside an Alpine test container. The test container fetches the custom page over a shared Docker network.

Push to the project branch and open **Actions > Build, deploy, and test**. The job checks the running containers, the page contents, and the commit served by Nginx. It also runs a second Terraform plan to check for drift and destroys the demo resources before the job ends.

To repeat the deployment locally, start Docker in Linux-container mode. Open Bash or Git Bash with Terraform installed and run these commands from the repository root.

```bash
revision="$(git rev-parse HEAD)"
printf '%s\n' "$revision" > revision.txt
docker build -t "cicd-web:$revision" .
export TF_VAR_web_image="$(docker image inspect --format '{{.Id}}' "cicd-web:$revision")"

terraform init
terraform apply
sh test.sh
docker exec test-client wget -qO- http://web/revision.txt
terraform destroy
```
