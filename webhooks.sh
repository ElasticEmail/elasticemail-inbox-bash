# shellcheck shell=bash
# Verify Elastic Email Inbox webhook signatures (Standard Webhooks).
#
# Hand-written; not generated. Maintained in public-sdk-pipelines products/inbox/files/inbox-bash/.
# Needs Bash 4.3 or later, OpenSSL (`openssl`), `base64` and `od`. Source it, then call inbox_verify_webhook:
#
#   . ./webhooks.sh
#   if inbox_verify_webhook "$INBOX_WEBHOOK_SECRET" headers.txt body.bin; then ...; fi
#
# headers.txt holds the request headers, one "Name: value" per line (names in any case, CRLF line ends are
# fine), for example what `curl -D` writes. body.bin holds the body exactly as received.

INBOX_WEBHOOK_TOLERANCE_SECONDS=300

# inbox_verify_webhook SECRET HEADERS_FILE BODY_FILE [NOW]
# Returns 0 when the request was signed with SECRET (whsec_...) less than 5 minutes before NOW (Unix
# seconds, default the current time), 1 otherwise.
inbox_verify_webhook() {
    local secret=$1 headers_file=$2 body_file=$3 now=${4:-$(date +%s)}
    local webhook_id timestamp signatures key_hex expected candidate age

    webhook_id=$(_inbox_webhook_header "$headers_file" webhook-id)
    timestamp=$(_inbox_webhook_header "$headers_file" webhook-timestamp)
    signatures=$(_inbox_webhook_header "$headers_file" webhook-signature)
    [[ -n $webhook_id && -n $signatures && $timestamp =~ ^[0-9]+$ && -r $body_file ]] || return 1

    age=$((now - 10#$timestamp))
    ((age < 0)) && age=$((-age))
    ((age <= INBOX_WEBHOOK_TOLERANCE_SECONDS)) || return 1

    key_hex=$(printf '%s' "${secret#whsec_}" | base64 -d 2>/dev/null | od -An -v -tx1 | tr -d ' \n')
    [[ -n $key_hex ]] || return 1
    expected="v1,$({ printf '%s.%s.' "$webhook_id" "$timestamp"; cat "$body_file"; } |
        openssl dgst -sha256 -mac HMAC -macopt "hexkey:$key_hex" -binary | base64 | tr -d '\n')"

    for candidate in $signatures; do
        _inbox_webhook_equal "$candidate" "$expected" && return 0
    done
    return 1
}

# The value of header $2 in file $1, matched without regard to case; empty when it's missing.
_inbox_webhook_header() {
    local line name value
    while IFS= read -r line || [[ -n $line ]]; do
        line=${line%$'\r'}
        name=${line%%:*}
        [[ $line == *:* && ${name,,} == "$2" ]] || continue
        value=${line#*:}
        value=${value#"${value%%[![:space:]]*}"}
        printf '%s' "${value%"${value##*[![:space:]]}"}"
        return
    done < "$1"
}

# Compares every character, so the time taken doesn't depend on where the strings differ.
_inbox_webhook_equal() {
    local a=$1 b=$2 i diff=0
    ((${#a} == ${#b})) || return 1
    for ((i = 0; i < ${#a}; i++)); do
        [[ ${a:i:1} == "${b:i:1}" ]] || diff=1
    done
    return "$diff"
}
