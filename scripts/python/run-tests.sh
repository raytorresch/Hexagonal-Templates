#!/bin/bash
set -e

echo "🧪 Running tests with coverage..."
pytest --cov=app --cov-report=xml --cov-report=html --junitxml=test-results.xml

echo "🔍 Running security scan..."
bandit -r app/ -f json -o bandit-results.json

echo "📦 Checking dependencies..."
safety check --json > safety-report.json

echo "✅ All checks completed!"