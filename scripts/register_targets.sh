#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <kubectl-context> <target-group-arn>"
  exit 2
fi

CLUSTER_CTX="$1"
TG_ARN="$2"

echo "Gathering node IPs for context: $CLUSTER_CTX"
NODE_IPS=$(kubectl --context "$CLUSTER_CTX" get nodes -o json | jq -r '.items[].status.addresses[] | select(.type=="InternalIP") | .address' | tr '\n' ' ')

if [ -z "$NODE_IPS" ]; then
  echo "No node IPs found for context $CLUSTER_CTX"
  exit 1
fi

echo "Registering the following IPs to $TG_ARN: $NODE_IPS"
ARGS=()
for ip in $NODE_IPS; do
  ARGS+=(Id=$ip)
done

aws elbv2 register-targets --target-group-arn "$TG_ARN" --targets "${ARGS[@]}"

echo "Done."
