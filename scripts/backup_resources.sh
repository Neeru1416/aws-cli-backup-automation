#!/bin/bash

DATE=$(date +%Y-%m-%d)

mkdir -p backups/$DATE

aws ec2 describe-instances > backups/$DATE/ec2.json

aws ec2 describe-vpcs > backups/$DATE/vpcs.json

aws ec2 describe-subnets > backups/$DATE/subnets.json

aws ec2 describe-security-groups > backups/$DATE/security_groups.json

echo "Backup completed"
