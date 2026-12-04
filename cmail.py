import smtplib
from email.message import EmailMessage
def send_mail(to,subject,body):
    try:
        obj=smtplib.SMTP_SSL('smtp.gmail.com',465)
        obj.login('atlurisiri2005@gmail.com','raem ruzm odae paao')
        msg=EmailMessage()
        msg['FORM']='atlurisiri2005@gmail.com'
        msg['SUBJECT']=subject
        msg['TO']=to
        msg.set_content(body)
        obj.send_message(msg)
        print('Email sent')
    except Exception as e:
        print('could not sent email',str(e))