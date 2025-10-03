OPENSHIFT_PROJECT=$(cat .openshift_project)
oc project $OPENSHIFT_PROJECT
API_URL=$(cat .api_url)
TOKEN=$(cat .service_account_token )
oc login --insecure-skip-tls-verify=true --token=${TOKEN} --server=${API_URL} 

