#!/usr/bin/env bash
set -e

cd "$(dirname "$0")/../terraform"

ALB_DNS=$(terraform output -raw alb_dns_name)

echo "ALB DNS: $ALB_DNS"

echo
echo "Testing /health ..."
curl -i "http://$ALB_DNS/health" || exit 1

echo
echo "Testing / ..."
curl -i "http://$ALB_DNS/" || exit 1

echo
echo "Tests passed."