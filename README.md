# 🌐 Terraform AWS S3 Static Website Hosting

This project uses **Terraform** to provision an **Amazon S3 bucket** for static website hosting. It automatically generates a unique bucket name, configures the bucket for hosting, uploads `index.html` and `style.css`, and applies a policy for public access.

---

## 🚀 Features
- Infrastructure managed entirely with **Terraform**
- Creates an S3 bucket with a random name
- Configures static website hosting
- Uploads HTML and CSS files
- Applies bucket policy for public read access

---

## 🛠️ Prerequisites
Before you begin, ensure you have the following installed:
- [Terraform](https://developer.hashicorp.com/terraform/downloads) (v1.3+ recommended)
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) (configured with valid credentials)
- [AWS account](https://aws.amazon.com)

---

## 📖 Usage

### 1️⃣ Clone the repository
```bash
git clone https://github.com/<your-username>/aws-web-hosting.git
cd aws-web-hosting
```

### 2️⃣ Initialize Terraform
```
terraform init
```
### 3️⃣ Review the execution plan
```
terraform plan
```
### 4️⃣ Apply the configuration
```
terraform apply -auto-approve
```
### 5️⃣ Access your website

After deployment, Terraform will output the S3 bucket endpoint URL.
Open it in your browser to view the static website.

## 🗑️ Cleanup

To avoid charges, destroy all resources when no longer needed:
```
terraform destroy -auto-approve
```

## 📌 Notes

The bucket name is randomly generated to avoid conflicts.

The website will be publicly accessible.

Ensure your AWS credentials have permissions to manage S3 resources.
