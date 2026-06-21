# Module 15: Cloud Fundamentals (AWS)

## Exercise: AWS Service Configuration

### 1. EC2 Instance Setup
```bash
# Launch EC2 via AWS CLI
aws ec2 run-instances \
    --image-id ami-0abcdef1234567890 \
    --instance-type t2.micro \
    --key-name my-key-pair \
    --security-group-ids sg-12345678 \
    --subnet-id subnet-12345678

# Connect via SSH
ssh -i my-key-pair.pem ec2-user@<public-ip>
```

### 2. S3 Bucket Operations
```bash
# Create bucket
aws s3 mb s3://my-deepskilling-bucket

# Upload file
aws s3 cp app.jar s3://my-deepskilling-bucket/

# List contents
aws s3 ls s3://my-deepskilling-bucket/
```

### 3. RDS Database Setup
```bash
# Create RDS instance
aws rds create-db-instance \
    --db-instance-identifier mydb \
    --db-instance-class db.t3.micro \
    --engine mysql \
    --master-username admin \
    --master-user-password password123 \
    --allocated-storage 20
```

### 4. Lambda Function (Serverless)
```javascript
// index.js - AWS Lambda handler
exports.handler = async (event) => {
    console.log('Event:', JSON.stringify(event));
    
    const response = {
        statusCode: 200,
        body: JSON.stringify({
            message: 'Hello from Lambda!',
            input: event
        })
    };
    
    return response;
};
```

### Cloud Comparison
| Feature | AWS | Azure | GCP |
|---------|-----|-------|-----|
| Compute | EC2 | VM | Compute Engine |
| Serverless | Lambda | Functions | Cloud Functions |
| Database | RDS | SQL DB | Cloud SQL |
| Storage | S3 | Blob | Cloud Storage |
| Container | ECS | ACI | GKE |
