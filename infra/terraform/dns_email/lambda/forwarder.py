import json
import boto3
import base64

ses = boto3.client("ses")

FORWARDS = json.loads(
    __import__("os").environ.get("EMAIL_FORWARDS", "{}")
)

def handler(event, context):
    record = event["Records"][0]
    mail = record["ses"]["mail"]

    raw_message = base64.b64decode(
        record["ses"]["mail"]["commonHeaders"]["messageId"]
    )

    to_addr = mail["destination"][0]
    local = to_addr.split("@")[0]

    target = FORWARDS.get(local)
    if not target:
        print(f"No forward for {local}")
        return

    ses.send_raw_email(
        Destinations=[target],
        RawMessage={"Data": raw_message}
    )
