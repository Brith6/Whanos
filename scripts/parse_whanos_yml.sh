#!/bin/bash
if [ -f "whanos.yml" ]; then
  REPLICAS=$(grep 'replicas:' whanos.yml | awk '{print $2}')
  echo "REPLICAS=${REPLICAS:-1}"
else
  echo "REPLICAS=1"
fi