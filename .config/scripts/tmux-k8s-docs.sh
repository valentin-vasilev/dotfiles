#!/usr/bin/env bash

mode=$(printf 'API Reference\nConcepts / Tasks / Tutorials' | fzf --prompt="k8s docs > " --color=bg:-1,bg+:-1,gutter:-1)
[[ -z "$mode" ]] && exit 0

if [[ "$mode" == "API Reference" ]]; then
  url=$(cat <<'EOF' | fzf --prompt="resource > " --color=bg:-1,bg+:-1,gutter:-1 | awk '{print $NF}'
Pod                          https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/pod-v1/
Deployment                   https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/deployment-v1/
StatefulSet                  https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/stateful-set-v1/
DaemonSet                    https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/daemon-set-v1/
ReplicaSet                   https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/replica-set-v1/
Job                          https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/job-v1/
CronJob                      https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/cron-job-v1/
Service                      https://kubernetes.io/docs/reference/kubernetes-api/service-resources/service-v1/
Ingress                      https://kubernetes.io/docs/reference/kubernetes-api/service-resources/ingress-v1/
IngressClass                 https://kubernetes.io/docs/reference/kubernetes-api/service-resources/ingress-class-v1/
NetworkPolicy                https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/network-policy-v1/
EndpointSlice                https://kubernetes.io/docs/reference/kubernetes-api/service-resources/endpoint-slice-v1/
ConfigMap                    https://kubernetes.io/docs/reference/kubernetes-api/config-and-storage-resources/config-map-v1/
Secret                       https://kubernetes.io/docs/reference/kubernetes-api/config-and-storage-resources/secret-v1/
PersistentVolume             https://kubernetes.io/docs/reference/kubernetes-api/config-and-storage-resources/persistent-volume-v1/
PersistentVolumeClaim        https://kubernetes.io/docs/reference/kubernetes-api/config-and-storage-resources/persistent-volume-claim-v1/
StorageClass                 https://kubernetes.io/docs/reference/kubernetes-api/config-and-storage-resources/storage-class-v1/
ClusterRole                  https://kubernetes.io/docs/reference/kubernetes-api/authorization-resources/cluster-role-v1/
ClusterRoleBinding           https://kubernetes.io/docs/reference/kubernetes-api/authorization-resources/cluster-role-binding-v1/
Role                         https://kubernetes.io/docs/reference/kubernetes-api/authorization-resources/role-v1/
RoleBinding                  https://kubernetes.io/docs/reference/kubernetes-api/authorization-resources/role-role-binding-v1/
ServiceAccount               https://kubernetes.io/docs/reference/kubernetes-api/authentication-resources/service-account-v1/
Namespace                    https://kubernetes.io/docs/reference/kubernetes-api/cluster-resources/namespace-v1/
Node                         https://kubernetes.io/docs/reference/kubernetes-api/cluster-resources/node-v1/
HorizontalPodAutoscaler      https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/horizontal-pod-autoscaler-v2/
PodDisruptionBudget          https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/pod-disruption-budget-v1/
ResourceQuota                https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/resource-quota-v1/
LimitRange                   https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/limit-range-v1/
CustomResourceDefinition     https://kubernetes.io/docs/reference/kubernetes-api/extend-resources/custom-resource-definition-v1/
EOF
)
else
  url=$(cat <<'EOF' | fzf --prompt="topic > " --color=bg:-1,bg+:-1,gutter:-1 | awk '{print $NF}'
Pods                         https://kubernetes.io/docs/concepts/workloads/pods/
Deployments                  https://kubernetes.io/docs/concepts/workloads/controllers/deployment/
StatefulSets                 https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/
Jobs                         https://kubernetes.io/docs/concepts/workloads/controllers/job/
CronJobs                     https://kubernetes.io/docs/concepts/workloads/controllers/cron-jobs/
Services                     https://kubernetes.io/docs/concepts/services-networking/service/
DNS in Kubernetes            https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/
Ingress                      https://kubernetes.io/docs/concepts/services-networking/ingress/
Network Policies             https://kubernetes.io/docs/concepts/services-networking/network-policies/
Volumes                      https://kubernetes.io/docs/concepts/storage/volumes/
Persistent Volumes           https://kubernetes.io/docs/concepts/storage/persistent-volumes/
Storage Classes              https://kubernetes.io/docs/concepts/storage/storage-classes/
ConfigMaps                   https://kubernetes.io/docs/concepts/configuration/configmap/
Secrets                      https://kubernetes.io/docs/concepts/configuration/secret/
Resource Management          https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
RBAC Authorization           https://kubernetes.io/docs/reference/access-authn-authz/rbac/
Service Accounts             https://kubernetes.io/docs/concepts/security/service-accounts/
Pod Security Standards       https://kubernetes.io/docs/concepts/security/pod-security-standards/
Node Affinity                https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/
Taints and Tolerations       https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/
Namespaces                   https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/
Labels and Selectors         https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/
EOF
)
fi

[[ -n "$url" ]] && open "$url"
