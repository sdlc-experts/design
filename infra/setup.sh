#!/usr/bin/env bash
# One-time (and safe to re-run) AWS setup of the design system's hosting. Run from an admin session in the
# sdlc-experts AWS account (for example AWS CloudShell in eu-north-1), never from a pipeline:
#   bash infra/setup.sh
# Creates or updates the sdlc-design stack (bucket, CloudFront, GitHub deploy role), then publishes once.
set -euo pipefail
REGION="${AWS_REGION:-eu-north-1}"
cd "$(dirname "$0")/.."
aws cloudformation deploy --region "$REGION" --stack-name sdlc-design \
  --template-file infra/design.yml --capabilities CAPABILITY_NAMED_IAM \
  --tags app=design --no-fail-on-empty-changeset
bash infra/publish.sh
aws cloudformation describe-stacks --region "$REGION" --stack-name sdlc-design \
  --query 'Stacks[0].Outputs[].[OutputKey,OutputValue]' --output text
