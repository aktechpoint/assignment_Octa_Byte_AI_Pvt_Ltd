import boto3
import os
import subprocess
from datetime import datetime

s3 = boto3.client('s3')

def lambda_handler(event, context):

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

    backup_file = f"/tmp/postgres_backup_{timestamp}.sql"

    dump_command = [
        "pg_dump",
        "-h", os.environ['DB_HOST'],
        "-p", os.environ['DB_PORT'],
        "-U", os.environ['DB_USER'],
        "-d", os.environ['DB_NAME'],
        "-f", backup_file
    ]

    env = os.environ.copy()
    env["PGPASSWORD"] = os.environ['DB_PASSWORD']

    subprocess.run(
        dump_command,
        env=env,
        check=True
    )

    s3_key = f"postgres/{timestamp}.sql"

    s3.upload_file(
        backup_file,
        os.environ['S3_BUCKET'],
        s3_key
    )

    return {
        "statusCode": 200,
        "message": f"Backup uploaded: {s3_key}"
    }

    // add iam polisy for lambda to access s3 and rds
    // shdule this lambda to run every day at any time  using cloudwatch events