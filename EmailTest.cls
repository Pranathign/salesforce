public class EmailTest {
    public static void sendTestEmail() {

        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();

        String[] toAddresses = new String[] {'pranathign@gmail.com'};
        mail.setToAddresses(toAddresses);

        mail.setSubject('Salesforce Test Email');
        mail.setPlainTextBody('If you see this, your Apex code is working perfectly!');

        try {
            Messaging.SendEmailResult[] results =
                Messaging.sendEmail(
                    new Messaging.SingleEmailMessage[] { mail }
                );

            if (results[0].isSuccess()) {
                System.debug('Email sent successfully from Apex!');
            } else {
                System.debug(
                    'Email failed to send: ' +
                    results[0].getErrors()[0].getMessage()
                );
            }

        } catch (Exception e) {
            System.debug('An error occurred: ' + e.getMessage());
        }
    }
}
