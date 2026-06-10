class ContactMailer < ApplicationMailer
  def self.configured?
    ENV["SMTP_ADDRESS"].present?
  end

  def new_message(contact_message)
    @contact_message = contact_message

    mail to: ENV.fetch("CONTACT_EMAIL", "info@slimbytes.nl"),
         reply_to: contact_message.email,
         subject: "New enquiry from #{contact_message.name} — slimbytes.nl"
  end
end
