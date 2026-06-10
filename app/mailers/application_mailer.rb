class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("MAIL_FROM", "noreply@slimbytes.nl")
  layout "mailer"
end
