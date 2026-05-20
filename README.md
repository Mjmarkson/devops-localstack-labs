# DevOps LocalStack Lab — Task 1

## Project: S3 Storage Automation using Terraform + LocalStack + AWS CLI + Bash

### Scenario

A developer needs a storage bucket for application uploads. Instead of provisioning resources manually in AWS, this project uses LocalStack to emulate AWS locally and Terraform to create infrastructure.

---

## Goal

Build and automate:

* Create an S3 bucket with Terraform
* Use LocalStack as a local AWS environment
* Verify resources using AWS CLI
* Upload files to S3
* Automate file deletion using Bash scripting

Tools used:

* Linux/macOS terminal
* Docker
* LocalStack
* Terraform
* AWS CLI
* Bash scripting
* VS Code
* Git/GitHub

---

## Architecture

```
Terraform
     ↓
LocalStack (AWS emulator)
     ↓
S3 Bucket
     ↓
AWS CLI
     ↓
Bash automation
```

---

## Step 1: Start LocalStack

Command used:

```bash
docker run -it -p 4566:4566 \
-e LOCALSTACK_AUTH_TOKEN="YOUR_TOKEN" \
-v /var/run/docker.sock:/var/run/docker.sock \
localstack/localstack
```

Verify:

```bash
curl http://127.0.0.1:4566/_localstack/health
```

Expected:

```json
"s3":"available"
```

---

## Step 2: Create Project Structure

```
level1-s3/
├── provider.tf
├── main.tf
├── scripts/
│   └── cleanup.sh
└── README.md
```

---

## Step 3: Configure Terraform Provider

provider.tf

```hcl
provider "aws" {
  access_key = "test"
  secret_key = "test"
  region     = "us-east-1"

  endpoints {
    s3 = "http://localhost:4566"
  }

  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  s3_use_path_style           = true
}
```

Explanation:

The provider redirects Terraform from real AWS to LocalStack running locally.

---

## Step 4: Create S3 Bucket Resource

main.tf

```hcl
resource "aws_s3_bucket" "uploads" {
  bucket = "company-upload-bucket"
}
```

---

## Step 5: Initialize and Apply Terraform

```bash
terraform init
terraform apply
```

Confirm:

```
yes
```

---

## Step 6: Verify Bucket

```bash
aws --endpoint-url=http://localhost:4566 s3 ls
```

Expected:

```
company-upload-bucket
```

---

## Step 7: Upload Test File

Create file:

```bash
echo "DevOps journey" > notes.txt
```

Upload:

```bash
aws --endpoint-url=http://localhost:4566 \
s3 cp notes.txt s3://company-upload-bucket
```

Verify:

```bash
aws --endpoint-url=http://localhost:4566 \
s3 ls s3://company-upload-bucket
```

---

## Step 8: Bash Automation

cleanup.sh

```bash
#!/bin/bash

BUCKET="company-upload-bucket"
FILE="notes.txt"

echo "Deleting $FILE from $BUCKET..."

aws --endpoint-url=http://localhost:4566 \
s3 rm s3://$BUCKET/$FILE

echo "Cleanup completed"
```

Grant permissions:

```bash
chmod +x scripts/cleanup.sh
```

Run:

```bash
./scripts/cleanup.sh
```

---

## Challenges Encountered

### Issue:

LocalStack license activation failed.

Resolution:
Passed LOCALSTACK_AUTH_TOKEN into Docker and mounted Docker socket.

---

## Lessons Learned

* Difference between provider and resource in Terraform
* Redirecting Terraform to LocalStack
* Using AWS CLI against local AWS services
* Bash automation concepts
* LocalStack as a DevOps learning environment

---

## Future Improvements

* Delete files older than x days
* Add Terraform variables
* Store Terraform state remotely
* Integrate with GitHub Actions
* Extend to SQS and Lambda
