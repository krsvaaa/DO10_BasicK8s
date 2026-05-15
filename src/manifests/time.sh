#!/bin/bash

START=$(date +%s)

kubectl apply -f 3_booking.yml

kubectl rollout status deployment/booking-service

kubectl wait --for=condition=available --timeout=120s deployment/booking-service

END=$(date +%s)

echo "TIME: $((END-START)) sec"
