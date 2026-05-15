#!/bin/bash

services=(
  booking
  database
  gateway
  hotel
  loyalty
  payment
  report
  session
  rabbitmq
)

pods=(
  booking-service-6ccc774b88-pfl72
  database-664fcff5b8-kbrj2
  gateway-service-f59fb95b9-f5mdd
  hotel-service-79989b857c-9dh54
  loyalty-service-54f4489d84-5ssr2
  payment-service-55b94cffcf-sshhz
  rabbitmq-65b4c6bdcd-mj9qk
  report-service-7ff7dd464c-svdgq
  session-service-bdc5874b-mj8dl
)

separator="============================================================"

run_cmd() {
  echo ">>> $1"
  eval "$1"
  echo ""
  echo "$separator"
  echo ""
}

for s in "${services[@]}"; do
  run_cmd "kubectl get deployment ${s}-service"
  run_cmd "kubectl get configmap ${s}-config"
  run_cmd "kubectl get secret ${s}-secrets"
  run_cmd "kubectl get service ${s}-service"

  run_cmd "kubectl describe deployment ${s}-service"
  run_cmd "kubectl describe configmap ${s}-config"
  run_cmd "kubectl describe secret ${s}-secrets"
  run_cmd "kubectl describe service ${s}-service"
done

for p in "${pods[@]}"; do
  run_cmd "kubectl describe pod ${p}"
done
