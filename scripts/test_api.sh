#!/bin/bash

# HubSpot API Test Script
ACCESS_TOKEN="${HUBSPOT_ACCESS_TOKEN:-pat-eu1-eeea1c28-cfe3-41bb-8f30-098c6a3dd234}"

echo "Testing HubSpot API access..."
echo "================================"
echo ""

# Test 1: Get account information
echo "Test 1: Getting account information..."
echo "--------------------------------------"
RESPONSE1=$(curl --request GET \
  --url 'https://api.hubapi.com/integrations/v1/me' \
  --header "Authorization: Bearer ${ACCESS_TOKEN}" \
  --header 'Content-Type: application/json' \
  --silent \
  --show-error)

echo "$RESPONSE1" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE1"
PORTAL_ID=$(echo "$RESPONSE1" | grep -o '"portalId":[0-9]*' | grep -o '[0-9]*')
if [ ! -z "$PORTAL_ID" ]; then
    echo "✓ Success! Portal ID: $PORTAL_ID"
fi
echo ""
echo ""

# Test 2: Get contacts (limited to 10)
echo "Test 2: Getting contacts (limit 10)..."
echo "--------------------------------------"
RESPONSE2=$(curl --request GET \
  --url 'https://api.hubapi.com/crm/v3/objects/contacts?limit=10' \
  --header "Authorization: Bearer ${ACCESS_TOKEN}" \
  --header 'Content-Type: application/json' \
  --silent \
  --show-error)

echo "$RESPONSE2" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE2"
CONTACT_COUNT=$(echo "$RESPONSE2" | grep -o '"id"' | wc -l)
if [ ! -z "$CONTACT_COUNT" ] && [ "$CONTACT_COUNT" -gt 0 ]; then
    echo "✓ Success! Found contacts"
fi
echo ""
echo ""

# Test 3: Get account details
echo "Test 3: Getting account details..."
echo "--------------------------------------"
RESPONSE3=$(curl --request GET \
  --url 'https://api.hubapi.com/account-info/v3/details' \
  --header "Authorization: Bearer ${ACCESS_TOKEN}" \
  --header 'Content-Type: application/json' \
  --silent \
  --show-error)

echo "$RESPONSE3" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE3"
ACCOUNT_TYPE=$(echo "$RESPONSE3" | grep -o '"accountType":"[^"]*"' | cut -d'"' -f4)
if [ ! -z "$ACCOUNT_TYPE" ]; then
    echo "✓ Success! Account Type: $ACCOUNT_TYPE"
fi
echo ""
echo ""

echo "================================"
echo "API tests completed!"

