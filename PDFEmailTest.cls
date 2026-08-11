public class PDFEmailTest {

    public static void sendPDFEmail() {

        // 1. SET THE RECIPIENT
        Messaging.SingleEmailMessage mail =
            new Messaging.SingleEmailMessage();

        String[] toAddresses =
            new String[] {'pranathign@gmail.com'};

        mail.setToAddresses(toAddresses);

        // 2. SET EMAIL DETAILS
        mail.setSubject('Salesforce Lab Assignment: PDF Attachment Proof');

        mail.setPlainTextBody(
            'Hello! Please find your automatically generated PDF file attached to this email.'
        );

        // 3. CREATE THE PDF FILE ATTACHMENT
        Messaging.EmailFileAttachment attachment =
            new Messaging.EmailFileAttachment();

        attachment.setContentType('application/pdf');

        attachment.setFileName('Salesforce_Lab_Submission.pdf');

        // 4. CREATE THE PDF CONTENT
        String pdfContent =
            '<html>' +
            '<head>' +
            '<style>' +
            'body { font-family: Arial, sans-serif; margin: 30px; color: #333; }' +
            'h1 { color: #0056b3; border-bottom: 2px solid #0056b3; padding-bottom: 10px; }' +
            '.success-box { background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; border: 1px solid #c3e6cb; margin-top: 20px; }' +
            '</style>' +
            '</head>' +
            '<body>' +
            '<h1>SALESFORCE APEX LAB SUBMISSION</h1>' +
            '<p><strong>Student Verification:</strong> Test executed successfully.</p>' +
            '<p>This PDF document was generated programmatically from Apex code.</p>' +
            '<div class="success-box">' +
            '<strong>Status:</strong> Verified &amp; Sent to Inbox Successfully!' +
            '</div>' +
            '</body>' +
            '</html>';

        // Convert HTML content into PDF
        attachment.setBody(Blob.toPDF(pdfContent));

        // 5. ATTACH PDF TO EMAIL
        mail.setFileAttachments(
            new Messaging.EmailFileAttachment[] { attachment }
        );

        // 6. SEND EMAIL
        try {

            Messaging.SendEmailResult[] results =
                Messaging.sendEmail(
                    new Messaging.SingleEmailMessage[] { mail }
                );

            if (results[0].isSuccess()) {

                System.debug(
                    'PDF Email sent successfully from Apex!'
                );

            } else {

                System.debug(
                    'Email failed to send: ' +
                    results[0].getErrors()[0].getMessage()
                );
            }

        } catch (Exception e) {

            System.debug(
                'An unexpected error occurred: ' +
                e.getMessage()
            );
        }
    }
}
