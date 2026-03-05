# AWS IAM Policy für n8n Quote Generation

Dieses Verzeichnis enthält die IAM Policy für sichere n8n Automation mit AWS Bedrock, S3, Lambda und weiteren Services.

## Datei: n8n-automation-policy.json

Vollständige IAM Policy mit folgendem Scope:

### Erlaubte Aktionen

| Service | Aktion | Grund |
|---------|--------|-------|
| **Bedrock** | InvokeModel, InvokeModelWithResponseStream | Claude 3.5 Sonnet API Aufrufe |
| **S3** | GetObject, PutObject, DeleteObject, ListBucket | Angebote speichern/archivieren |
| **Lambda** | InvokeFunction, GetFunction, ListFunctions | Optional: PDF-Generierung |
| **CloudFormation** | DescribeStacks, GetTemplate | Read-only für Infrastructure-as-Code |
| **CloudFront** | CreateInvalidation, GetInvalidation | Cache-Invalidierung nach Updates |
| **Textract** | AnalyzeDocument, DetectDocumentText, StartDocumentAnalysis | OCR für Dokumentenverarbeitung |
| **SES** | SendEmail, SendRawEmail, GetSendStatistics | E-Mail-Versand für Angebote |
| **SQS** | SendMessage, ReceiveMessage, DeleteMessage | Asynchrone Workflow-Queuing |
| **SNS** | Publish, ListTopics | Notifications & Alerts |
| **CloudWatch Logs** | GetLogEvents, DescribeLogGroups | Debugging & Monitoring |
| **SSM Parameter Store** | GetParameter, GetParameters | Secrets-Management |

### Explizit verweigerte Aktionen (Security)

```
- IAM: Keine Rollen-Verwaltung
- Organizations: Keine Account-Verwaltung
- Billing: Keine Budget-Änderungen
- CloudTrail: Keine Audit-Log-Änderungen
- GuardDuty: Keine Security-Settings
- KMS: Keine Key-Löschung
- EC2: Keine Instance-Terminierung
- RDS: Keine DB-Löschung
- DynamoDB: Keine Table-Löschung
- S3: Keine Bucket-Löschung
- CloudFormation: Keine Stack-Löschung
- STS: Kein AssumeRole
```

## Setup-Anleitung

### 1. IAM User erstellen (AWS Console)

```
IAM Dashboard
  → Users
  → Create user
  → Username: n8n-quote-automation
  → Next
```

### 2. Policy attachieren

```
Attach policies directly
  → "Use existing policy" (not managed policies)
  → Paste contents of n8n-automation-policy.json into inline policy editor
```

Oder: Copy-paste der JSON-Policy als **Inline Policy**.

### 3. Access Key generieren

```
Users → n8n-quote-automation → Security credentials
  → Access keys
  → Create access key
  → Application running on AWS EC2 or Lambda (optional)
  → Copy Access Key ID + Secret Access Key
```

### 4. .env konfigurieren

```bash
AWS_ACCESS_KEY_ID=AKIA...
AWS_SECRET_ACCESS_KEY=...
AWS_REGION=eu-central-1
```

## Best Practices

### 1. Resource-Einschränkung (optional)

Um die Policy noch restriktiver zu gestalten, beschränke S3 auf spezifische Buckets:

```json
{
  "Sid": "S3DemoWorkspace",
  "Effect": "Allow",
  "Action": ["s3:*"],
  "Resource": [
    "arn:aws:s3:::bojatschkin-quotes",
    "arn:aws:s3:::bojatschkin-quotes/*"
  ]
}
```

### 2. Bedrock Model-Restriction (optional)

Um nur Claude 3.5 Sonnet zu erlauben:

```json
{
  "Sid": "BedrockInference",
  "Effect": "Allow",
  "Action": ["bedrock:InvokeModel"],
  "Resource": [
    "arn:aws:bedrock:eu-central-1::foundation-model/anthropic.claude-3-5-sonnet*"
  ]
}
```

### 3. Rotation

Access Keys sollten regelmäßig rotiert werden:

```bash
# Neuen Access Key generieren
# Alten Key aus .env entfernen
# Alten Key in AWS Console deaktivieren/löschen
```

### 4. Monitoring

CloudWatch Logs überwachen für n8n-Aktivität:

```bash
aws logs tail /aws/n8n --follow
```

## Bedrock Model Zugriff freischalten

n8n benötigt Zugriff auf die Claude 3.5 Sonnet Modelle in AWS Bedrock:

1. **AWS Console** → **Bedrock** → **Model access**
2. **Manage model access**
3. **Anthropic** auswählen
4. Folgende Modelle aktivieren:
   - `claude-3-5-sonnet-20241022`
   - `claude-3-5-sonnet` (falls verfügbar)
5. **Save changes**

Dann können die Modelle über die API aufgerufen werden.

## Kosten-Alarm

Um Überraschungen zu vermeiden, CloudWatch Alarm für Bedrock-Kosten einrichten:

```bash
# AWS CLI
aws cloudwatch put-metric-alarm \
  --alarm-name bedrock-spending-alarm \
  --alarm-description "Alert wenn Bedrock-Kosten $100/Monat übersteigen" \
  --metric-name EstimatedCharges \
  --namespace AWS/Billing \
  --statistic Maximum \
  --period 3600 \
  --threshold 100 \
  --comparison-operator GreaterThanThreshold
```

## Sicherheits-Checkliste

- [ ] IAM User erstellt (nicht Root Account!)
- [ ] Policy attachiert
- [ ] Access Key generiert
- [ ] Credentials in `.env` (nicht in Code)
- [ ] `.env` in `.gitignore`
- [ ] Bedrock Model Access aktiviert
- [ ] Erste Test-Anfrage erfolgreich
- [ ] CloudWatch Logs monitored
- [ ] Cost Alarm eingerichtet

## Troubleshooting

### "Access Denied" für Bedrock

1. Policy attached?
2. Bedrock Model Access aktiviert (siehe oben)?
3. Richtige Region (eu-central-1)?
4. Credentials aktuell (kein abgelaufener Access Key)?

### "No such file or directory: n8n-automation-policy.json"

Stelle sicher, dass du im Repo-Root bist:

```bash
pwd  # sollte .../quote-generation-automation sein
cat iam/n8n-automation-policy.json  # sollte JSON anzeigen
```

### Access Key funktioniert nicht mehr

1. CloudTrail überprüfen: Was ist schief gelaufen?
2. Neuen Access Key generieren
3. Alten Key deaktivieren
4. .env aktualisieren

## Weitere Ressourcen

- [AWS IAM Policy Generator](https://awspolicygen.s3.amazonaws.com/policygen.html)
- [Bedrock API Permissions](https://docs.aws.amazon.com/bedrock/latest/userguide/security-iam.html)
- [n8n AWS Integration](https://docs.n8n.io/integrations/builtin/credentials/aws/)
- [AWS CLI Credential Configuration](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-quickstart.html)
