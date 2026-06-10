class PagesController < ApplicationController
  def home
    @contact_message = ContactMessage.new
  end
end
