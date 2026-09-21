# Salesforce Apex Lab – PDF Email Automation

This lab demonstrates sending an email with a PDF attachment using Salesforce Apex.

### Features
- Creates an email using `Messaging.SingleEmailMessage`.
- Generates a PDF programmatically using `Blob.toPDF()`.
- Attaches the generated PDF to the email.
- Sends the email to the specified recipient.
- Verifies successful email delivery through the Salesforce debug log and inbox.

### Files
- `PDFEmailTest.cls` – Apex class that generates and sends the PDF email.
- `Salesforce_Lab_Submission.pdf` – Generated PDF attachment.
- `EmailTest.cls` – Apex email testing class.
- `Image 1.jpeg` / `Image2.jpeg` – Execution/output screenshots.

### Result
The Apex code executed successfully, the PDF was generated and attached, and the email was successfully received in the inbox.
