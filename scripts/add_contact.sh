#!/bin/bash

# HubSpot API - Add Contact Script
ACCESS_TOKEN="${HUBSPOT_ACCESS_TOKEN:-pat-eu1-eeea1c28-cfe3-41bb-8f30-098c6a3dd234}"

# Get contact details from arguments or use defaults
FIRSTNAME="${1:-Max}"
LASTNAME="${2:-Mustermann}"
PHONE="${3:-71123}"

echo "Adding contact to HubSpot..."
echo "Name: $FIRSTNAME $LASTNAME"
echo "Phone: $PHONE"
echo "================================"
echo ""

# Create contact via HubSpot API
RESPONSE=$(curl --request POST \
  --url 'https://api.hubapi.com/crm/v3/objects/contacts' \
  --header "Authorization: Bearer ${ACCESS_TOKEN}" \
  --header 'Content-Type: application/json' \
  --data "{
    \"properties\": {
      \"firstname\": \"$FIRSTNAME\",
      \"lastname\": \"$LASTNAME\",
      \"phone\": \"$PHONE\"
    }
  }" \
  --silent \
  --show-error \
  --write-out "\nHTTP_STATUS:%{http_code}")

# Extract HTTP status code
HTTP_STATUS=$(echo "$RESPONSE" | grep "HTTP_STATUS" | cut -d: -f2)
BODY=$(echo "$RESPONSE" | sed '/HTTP_STATUS/d')

echo "Response:"
echo "$BODY" | python3 -m json.tool 2>/dev/null || echo "$BODY"
echo ""

if [ "$HTTP_STATUS" = "201" ]; then
    echo "✓ Success! Contact created successfully"
    CONTACT_ID=$(echo "$BODY" | grep -o '"id":"[^"]*"' | cut -d'"' -f4)
    if [ ! -z "$CONTACT_ID" ]; then
        echo "  Contact ID: $CONTACT_ID"
    fi
elif [ "$HTTP_STATUS" = "200" ]; then
    echo "✓ Success! Contact updated (may have already existed)"
    CONTACT_ID=$(echo "$BODY" | grep -o '"id":"[^"]*"' | cut -d'"' -f4)
    if [ ! -z "$CONTACT_ID" ]; then
        echo "  Contact ID: $CONTACT_ID"
    fi
else
    echo "✗ Error: HTTP Status $HTTP_STATUS"
    echo "  Please check the response above for details"
fi

echo ""
echo "================================"

