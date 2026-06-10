class ContactMessagesController < ApplicationController
  def create
    if honeypot_tripped?
      render turbo_stream: turbo_stream.replace("contact_form", partial: "contact_messages/success")
      return
    end

    @contact_message = ContactMessage.new(contact_message_params)

    if @contact_message.save
      ContactMailer.new_message(@contact_message).deliver_later if ContactMailer.configured?
      render turbo_stream: turbo_stream.replace("contact_form", partial: "contact_messages/success")
    else
      render turbo_stream: turbo_stream.replace("contact_form", partial: "contact_messages/form", locals: { contact_message: @contact_message }),
             status: :unprocessable_entity
    end
  end

  private

  def contact_message_params
    params.expect(contact_message: [ :name, :email, :company, :message ])
  end

  def honeypot_tripped?
    params.dig(:contact_message, :website).present?
  end
end
