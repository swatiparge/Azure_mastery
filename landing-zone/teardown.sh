#!/bin/sh
# Deletes the stack AND everything it created (RG, VNets, peerings, policy assignment).
az stack sub delete --name lz-stack --action-on-unmanage deleteAll --yes
