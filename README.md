# OpenShift Tools

A collection of shell scripts for automating OpenShift service account management and authentication.

## Scripts

### create_service_account.sh

Creates a service account in your current OpenShift namespace with admin permissions and saves authentication credentials locally.

**Usage:**
```bash
./create_service_account.sh
```

**What it does:**
- Ensures `.gitignore` exists and adds credential files to it automatically
- Captures the current namespace
- Creates/recreates a service account named `{namespace}-service-account`
- Grants admin role to the service account
- Generates a long-lived authentication token
- Saves credentials to local files for automated login

### openshift_login.sh

Performs automated login using previously saved credentials.

**Usage:**
```bash
./openshift_login.sh
```

**What it does:**
- Reads saved namespace, API URL, and token
- Executes `oc login` with saved credentials
- Skips TLS verification for development environments

## Workflow

1. Ensure you're logged into OpenShift and in the desired namespace
2. Run `./create_service_account.sh` to set up service account and save credentials
3. Use `./openshift_login.sh` for quick authentication in subsequent sessions

## Generated Files

The scripts create the following local files (should not be committed):

- `.openshift_project` - Current namespace name
- `.service_account_token` - Long-lived service account token
- `.api_url` - OpenShift API server URL

**IMPORTANT:** These files contain sensitive credentials. The `create_service_account.sh` script automatically creates/updates `.gitignore` to protect these files from being committed. If you need to manually add them, use:

```
.openshift_project
.service_account_token
.api_url
```

Committing tokens or secrets to version control exposes them to anyone with repository access and can lead to unauthorized access to your OpenShift environment.

## Requirements

- `oc` CLI tool installed and configured
- Active OpenShift session with permissions to create service accounts
- Permissions to grant admin role in the namespace
