# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a collection of OpenShift/Kubernetes automation scripts for managing service accounts and authentication.

## Key Scripts

### create_service_account.sh
Creates a service account in the current OpenShift namespace with admin permissions:
- Captures current namespace and writes to `.openshift_project`
- Creates or recreates a namespace-specific service account
- Grants admin role to the service account
- Generates a long-lived token (max duration) and saves to `.service_account_token`
- Captures API server URL and saves to `.api_url`

### openshift_login.sh
Performs automated login using saved credentials:
- Reads namespace from `.openshift_project`
- Reads API URL from `.api_url`
- Reads token from `.service_account_token`
- Executes `oc login` with saved credentials (skips TLS verification)

## Workflow

1. Run `./create_service_account.sh` first to set up service account and save credentials
2. Use `./openshift_login.sh` to authenticate in subsequent sessions

## Generated Files (Not Committed)

- `.openshift_project` - Current namespace name
- `.service_account_token` - Long-lived service account token
- `.api_url` - OpenShift API server URL

These files are used for automated authentication and should not be committed to version control.

## Remote System Access

- Permission granted for SSH to sv08.gw.lo
- All commands allowed to sv08.gw.lo
