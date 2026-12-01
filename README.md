# Terraform and Docker IaC Practice

I chose Option 4, automated infrastructure validation. Terraform starts an Nginx container named web and an Alpine container named test-client on the same Docker network. Nginx serves a custom index.html through a read-only bind mount. The smoke test uses the hostname web and checks that Nginx returns the custom heading. This catches network or mount problems after a deployment.

Run these commands in Bash with Docker running and Terraform installed:

```bash
terraform version
docker version
docker ps
terraform init
terraform fmt
terraform validate
terraform plan -out=deploy.tfplan
terraform apply deploy.tfplan
docker ps --filter network=iac-practice
docker network inspect iac-practice
bash test.sh
echo "Test exit status: $?"
terraform plan -detailed-exitcode
terraform destroy
```

The second plan should say No changes. The Actions workflow runs these checks on a GitHub-hosted Ubuntu machine, using Docker on that same machine.
