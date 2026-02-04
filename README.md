# 🚀 Strapi on AWS: A Complete Terraform Adventure

## Hey there! 👋

So, you want to deploy Strapi on AWS without clicking through a million buttons in the AWS console? You've come to the right place! This project takes all the pain out of setting up a headless CMS by automating everything with Terraform.

Think of this as your friendly guide to going from zero to a fully operational Strapi instance running on AWS. No more "where do I click?" moments—just code and clarity. ✨

### What does this actually do?

This project automatically spins up an EC2 instance, secures it with proper firewall rules, generates SSH keys, and gets Strapi ready to go. It's like having a friendly DevOps engineer working for you (minus the coffee breaks)!

---

## 🏗️ Here's How It's Built

Imagine you're constructing a house. You need the foundation, walls, doors, locks, and furniture. That's basically what this setup does, but for Strapi:

```
Your AWS Account (The Plot of Land)
│
├── 🔐 Security Group (The Fence)
│   └── Controls who can talk to your server
│
├── 💻 EC2 Instance (The House)
│   ├── Ubuntu 22.04 (clean OS)
│   ├── Node.js 20.x (the engine)
│   ├── npm packages (Strapi's fuel)
│   ├── SQLite database (local storage)
│   └── Your Strapi app (the main attraction!)
│
└── 🔑 SSH Key Pair (Your House Keys)
    └── Private key on your computer + Public key on AWS
```

Pretty straightforward, right?

---

## 📋 Before You Start (The Checklist)

Make sure you have these things ready:

- **AWS Account**: Duh! (Sign up at [aws.amazon.com](https://aws.amazon.com) if you don't have one)
- **Terraform**: The magic wand that builds everything (v1.14.3 or newer) — [Get it here](https://www.terraform.io/downloads.html)
- **Git**: For managing your code (comes pre-installed on most systems)
- **SSH Client**: To log into your server (Mac/Linux have it built-in; Windows use Git Bash)
- **Text Editor**: Your favorite code editor (VS Code, Sublime, whatever makes you happy)
- **A cup of coffee**: You're about to do something awesome ☕

---

## 📁 Here's What's Inside This Folder

Don't worry about understanding everything right now. Here's what each file does:

```
terraform/
├── main.tf                  # The main blueprint where everything connects
├── variables.tf             # The customizable settings
├── terraform.tfvars         # Your specific choices (region, size, etc)
├── output.tf                # What Terraform tells you after it's done
├── keypair.tf               # Creates your SSH keys (your house keys!)
├── security.tf              # The security rules (who can access what)
├── my-terraform-key.pem     # Your private key - KEEP THIS SAFE! 🔐
└── README.md                # You are here!
```

**Pro tip**: The `.pem` file is like your house key. Lose it, and you can't get in. NEVER commit it to Git!

---

## 📚 What Each Terraform File Does

### `main.tf`
Contains the core infrastructure:
- **aws_instance**: EC2 instance configuration (t3.micro, Ubuntu 22.04)
- **aws_security_group**: Firewall rules for SSH, HTTP, HTTPS, and Strapi port
- **aws_key_pair**: SSH key pair for secure instance access

### `keypair.tf`
Generates cryptographic keys:
- **tls_private_key**: Creates RSA 4096-bit private key
- **aws_key_pair**: Registers public key with AWS
- **local_file**: Saves private key to `.pem` file with secure permissions (0600)

### `variables.tf`
Defines all input variables:
- `aws_region`: AWS region (default: us-east-1)
- `instance_type`: EC2 instance type (default: t3.micro)
- `key_name`: Name for the SSH key pair
- `ami_id`: Ubuntu 22.04 LTS AMI ID

### `terraform.tfvars`
Sets specific values for variables used in deployments.

### `output.tf`
Provides outputs after deployment:
- `instance_public_ip`: Public IP address of EC2 instance
- `key_file_location`: Path to private key file
- `ssh_command`: Ready-to-use SSH connection command

---

## ⚡ Let's Get Started: The Quick Version

Ready to spin up your infrastructure? Follow along!

### 🏁 Step 1: Set Up Terraform

Open your terminal and navigate to your terraform folder:

```bash
cd terraform
terraform init
```

This downloads the AWS provider (the software that talks to AWS). Think of it as downloading the instruction manual.

**What you'll see:**
```
Initializing the backend...
Successfully configured the backend...
Initializing provider plugins...
```

### 📋 Step 2: Preview What's About to Happen

Before we actually build anything, let's see what Terraform is about to do:

```bash
terraform plan
```

This shows you everything that will be created. It's like a preview of the house before construction starts.

**Expected output:**
- ✅ 1 TLS private key will be created
- ✅ 1 AWS key pair will be created
- ✅ 1 local file (your .pem key) will be saved
- ✅ 1 security group will be created
- ✅ 1 EC2 instance will be launched

### 🔨 Step 3: Actually Build It

Ready to make it real? Type:

```bash
terraform apply
```

Terraform will ask: "Are you sure?" (Type `yes` and hit Enter)

Now sit back and watch the magic happen! ✨ This takes about 2-3 minutes.

**What you'll see at the end:**
```
Apply complete! Resources: 5 added, 0 changed, 0 destroyed.

Outputs:

instance_public_ip = "xx.xxx.xxx.xxx"
key_file_location = "my-terraform-key.pem"
ssh_command = "ssh -i my-terraform-key.pem ubuntu@xx.xxx.xxx.xxx"
```

**Real-world example output:**
```
Plan: 5 to add, 0 to change, 0 to destroy.

Changes to outputs:
  + instance_public_ip = (known after apply)
  + key_file_location  = "my-terraform-key.pem"
  + ssh_command        = (known after apply)

Do you want to perform these actions?
Terraform will perform the actions described above.
Only 'yes' will be accepted to approve.

Enter a value: yes

tls_private_key.ec2_key: Creating...
tls_private_key.ec2_key: Creation complete after 4s
local_file.private_key: Creating...
local_file.private_key: Creation complete
aws_key_pair.ec2_keypair: Creating...
aws_key_pair.ec2_keypair: Creation complete after 1s
aws_security_group.ec2_sg: Creating...
aws_security_group.ec2_sg: Creation complete after 9s
aws_instance.web: Still creating... [00m10s elapsed]
aws_instance.web: Creation complete after 15s

Apply complete! Resources: 5 added, 0 changed, 0 destroyed.

Outputs:

instance_public_ip = "XX.XXX.XXX.XXX"
key_file_location = "my-terraform-key.pem"
ssh_command = "ssh -i my-terraform-key.pem ubuntu@XX.XXX.XXX.XXX"
```

**Congratulations! Your infrastructure is live!** 🎉

✅ **Proof of successful deployment:**
- ✓ TLS private key created
- ✓ SSH keypair registered with AWS
- ✓ Security group configured
- ✓ EC2 instance launched and running
- ✓ Your IP address: `XX.XXX.XXX.XXX` (masked for security)

### 🔌 Step 4: Connect to Your New Server

Copy that SSH command from the output and run it:

```bash
ssh -i my-terraform-key.pem ubuntu@your-ec2-public-ip
```

**Success looks like this:**
```
ubuntu@ip-xxx-xxx-xxx-xxx:~$
```

You're now inside your brand new AWS EC2 instance! 🚀

---

## 🎉 Now Let's Get Strapi Running

You're logged into your server. Time for the fun part!

### 📦 Step 1: Update Everything

Fresh server, fresh updates:

```bash
sudo apt update && sudo apt upgrade -y
```

This tells the server "Hey, grab all the latest software patches." Like updating your phone.

### 🟢 Step 2: Install Node.js (The Engine)

Strapi runs on Node.js, so we need to install it:

```bash
# Download the setup script for Node.js 20.x (LTS - the stable version)
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -

# Install Node.js and npm (which comes with it)
sudo apt install -y nodejs npm git
```

**Verify it worked:**
```bash
node --version
npm --version
```

You should see something like `v20.x.x` and `9.x.x`. Perfect! ✅

### 📥 Step 3: Clone Your Strapi Project

Get your code from GitHub:

```bash
cd ~
git clone https://github.com/your-username/your-strapi-project.git
cd your-strapi-project
```

**Now you're in your project folder!**

### 🎁 Step 4: Install All Dependencies

This downloads all the packages Strapi needs:

```bash
npm install
```

**⚠️ Memory Warning**: On t3.micro (1GB RAM), this might struggle with a "Bus error." If it happens, add swap memory first:

```bash
# Add 3GB of swap (borrowed hard drive space acting like RAM)
sudo fallocate -l 3G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile

# Then try installing again
NODE_OPTIONS=--max-old-space-size=2048 npm install
```

### ⚙️ Step 5: Create Your Configuration File (.env)

Create a `.env` file with your settings:

```bash
nano .env
```

Paste this in (and generate your own secrets!):

```
HOST=0.0.0.0
PORT=1337
ADMIN_JWT_SECRET=7K+jFa+bvzcmHn92qSv4rXFWG9Xv3+KHD9DuaauSYsM=
API_TOKEN_SALT=ypiHueBcRv3noIfB5OYie5a5EB0+mgI095SchpKcG0o=
APP_KEYS="abc123,def456,ghi789"
DATABASE_CLIENT=sqlite
DATABASE_FILENAME=.tmp/data.db
NODE_ENV=development
```

**Generate your own secrets** (don't use the ones above for real):
```bash
openssl rand -base64 32
```

**Save the file**: Hit `Ctrl + O`, then `Enter`, then `Ctrl + X`

### 🏗️ Step 6: Launch Strapi!

Now start your Strapi app:

```bash
npm run develop
```

You should see something like:
```
[2026-02-04 11:30:45.123] info: Server has started successfully.
[2026-02-04 11:30:45.456] info: Welcome to Strapi 🚀
[2026-02-04 11:30:45.789] info: To manage your project 🔧, go to http://127.0.0.1:1337/admin
```

Strapi is now running! ✅

### 🌐 Step 7: Access Your Admin Panel

Open your browser and go to:

```
http://XX.XXX.XXX.XXX:1337/admin
```

(Replace `XX.XXX.XXX.XXX` with your actual IP from the Terraform outputs)

You should see the Strapi admin panel with the content builder!

**Real-world proof of successful deployment:**

Your Strapi instance is now running and accessible at your public IP on port 1337.

You can create content types, manage media, and build your API!

**What you'll see:**
- ✅ Content-Type Builder interface
- ✅ Collection types (Article, Author, BlogPost, Category, User)
- ✅ Single types (About, Global)
- ✅ Components and shared media library
- ✅ Full admin panel with plugins

**Congratulations!** 🎊 Your Strapi instance is live and running!

**Summary of what we achieved:**
- ✅ Terraform deployed EC2 instance
- ✅ SSH key pair created and secured
- ✅ Security groups configured
- ✅ Node.js 20.x installed
- ✅ Strapi application running on port 1337
- ✅ Admin panel accessible and working
- ✅ Database initialized
- ✅ Content types ready to use

---

## 🔐 Keeping Your Setup Secure

### Security Group Rules (Your Firewall)

Your Terraform setup automatically creates these rules:

| Who/What | Port | Why |
|----------|------|-----|
| 🔑 You (SSH) | 22 | So you can log in securely |
| 🌐 Everyone (HTTP) | 80 | Regular web traffic |
| 🔒 Everyone (HTTPS) | 443 | Encrypted web traffic |
| 💬 Everyone (Strapi) | 1337 | Your app itself |

### 🔑 Your SSH Keys - Handle With Care

Your `my-terraform-key.pem` file is precious:

❌ **DON'T:**
- Commit it to Git
- Email it to anyone
- Post it on the internet
- Leave it lying around

✅ **DO:**
- Keep it somewhere safe on your computer
- Add to `.gitignore`:
  ```
  *.pem
  .terraform/
  terraform.tfstate*
  ```
- Make it read-only (we did this automatically with 0600 permissions)
- Back it up somewhere safe (like a password manager)

### 🤐 Environment Variables - Keep Secrets Secret

Your `.env` file contains sensitive info:

```
# ADD THIS TO .gitignore!
.env
.env.local
.env.*.local
```

Never, ever commit this to Git. Your secrets should stay secret!

**Generate strong secrets**:
```bash
openssl rand -base64 32
```

Use different secrets for development and production. Future-you will thank you!

---

## 🛠️ Terraform Commands You'll Actually Use

Here are the commands you'll probably need:

```bash
# First time setup (download dependencies)
terraform init

# Check if your code is correct
terraform validate

# See what will happen before it happens (ALWAYS do this!)
terraform plan

# Make it happen!
terraform apply

# Uh oh, I need to delete everything
terraform destroy

# What resources do I currently have?
terraform state list

# Tell me everything about this resource
terraform state show aws_instance.web
```

**Pro tip:** Always run `terraform plan` before `terraform apply`. It's like previewing before you hit send on an important email!

---

## 📊 Keeping an Eye on Your App

### Is Strapi Running?

```bash
# If you used PM2
pm2 status

# See what's happening
pm2 logs strapi

# If you ran it in the foreground, you'll see logs in the terminal
```

### How's My Server Doing?

SSH into your instance and check:

```bash
# How much memory is being used?
free -h

# Is my disk full?
df -h

# Is Node.js actually running?
ps aux | grep node

# Is port 1337 listening?
netstat -tulpn | grep 1337
```

**Healthy output should look like:**
```
LISTEN     tcp    0    0 0.0.0.0:1337    0.0.0.0:*
```

### AWS CloudWatch (Optional but Cool)

You can watch your instance from the AWS Console:
- CPU usage
- Network traffic
- Disk activity
- Custom metrics

It's like a dashboard for your server!

---

## 🆘 Something Went Wrong? (Troubleshooting Guide)

Don't panic! Here are the most common issues and how to fix them.

### 😰 "Bus error (core dumped)" During npm install

**What's happening:** Your server ran out of memory. t3.micro only has 1GB RAM, and Strapi is a memory hog.

**The fix:**
```bash
# Add temporary memory (swap)
sudo fallocate -l 3G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile

# Try installing again
NODE_OPTIONS=--max-old-space-size=2048 npm install
```

If it keeps failing, upgrade to t3.small. It's worth it!

### 🚫 "Can't access Strapi at port 1337"

**Checklist:**
1. Is Strapi actually running? → `pm2 status`
2. Is the security group allowing port 1337?
   - Go to AWS Console → Security Groups → Check inbound rules
3. Are you using the right IP? → `terraform output instance_public_ip`
4. Wait 30 seconds (sometimes it takes a moment)

**Quick fix:**
```bash
# Check if Strapi is listening
sudo netstat -tulpn | grep 1337

# Restart Strapi
pm2 restart strapi
```

### ⚠️ "Missing admin.auth.secret configuration"

**What's happening:** Your `.env` file is missing the `ADMIN_JWT_SECRET`

**The fix:**
```bash
# Check your .env file
cat .env

# Generate a new secret if needed
openssl rand -base64 32

# Edit .env and add it
nano .env
```

### 💾 "npm install takes forever"

**What's happening:** You don't have enough memory.

**Solutions (in order):**
1. Add swap memory (see above)
2. Use: `NODE_OPTIONS=--max-old-space-size=2048 npm install --legacy-peer-deps`
3. Upgrade to t3.small instance (best long-term solution)

### 🔑 "Permission denied (publickey)"

**What's happening:** You're using the wrong key or it has wrong permissions.

**The fix:**
```bash
# Make sure permissions are right
chmod 600 my-terraform-key.pem

# Try connecting with the right key
ssh -i my-terraform-key.pem ubuntu@your-ip
```

### 🗑️ "I messed something up, start over?"

No problem! Destroy everything and start fresh:

```bash
cd terraform
terraform destroy
# Answer 'yes' when prompted

# Confirm it's gone
terraform state list
# Should show nothing
```

Then run `terraform apply` again!

---
