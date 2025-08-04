import json
import boto3
import urllib.parse
import os

cloudfront = boto3.client('cloudfront')

# Get Distribution ID from Lambda environment variable
DISTRIBUTION_ID = os.environ['DISTRIBUTION_ID']

def lambda_handler(event, context):
    print("Received event: ", json.dumps(event))
    
    for record in event['Records']:
        bucket_name = record['s3']['bucket']['name']
        key = urllib.parse.unquote_plus(record['s3']['object']['key'])

        # Create CloudFront invalidation for the specific object
        response = cloudfront.create_invalidation(
            DistributionId=DISTRIBUTION_ID,
            InvalidationBatch={
                'Paths': {
                    'Quantity': 1,
                    'Items': [f'/{key}']
                },
                'CallerReference': str(context.aws_request_id)
            }
        )
        
        print("Invalidation submitted: ", response['Invalidation']['Id'])
        
        return {
            'statusCode': 200,
            'body': json.dumps('Invalidation triggered for: ' + key)
        }
