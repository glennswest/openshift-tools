#!/bin/bash

# Ensure .gitignore exists and contains entries for sensitive files
if [ ! -f .gitignore ]; then
    touch .gitignore
fi

for entry in .openshift_project .service_account_token .api_url; do
    if ! grep -qx "$entry" .gitignore 2>/dev/null; then
        echo "$entry" >> .gitignore
    fi
done

export CURRENT_NAMESPACE=$(oc project -q)
echo $CURRENT_NAMESPACE > .openshift_project
oc delete serviceaccount/${CURRENT_NAMESPACE}-service-account > /dev/null
oc create serviceaccount ${CURRENT_NAMESPACE}-service-account
oc policy add-role-to-user admin -z ${CURRENT_NAMESPACE}-service-account -n ${CURRENT_NAMESPACE}
TOKEN=$(oc create token ${CURRENT_NAMESPACE}-service-account --duration=2147483647s)
echo $TOKEN > .service_account_token
APIURL=$(oc whoami --show-server)
echo $APIURL > .api_url

echo "Service account created and .gitignore updated to protect credentials"
