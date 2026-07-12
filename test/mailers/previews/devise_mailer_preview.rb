class DeviseMailerPreview < ActionMailer::Preview
  def confirmation_instructions
    Devise::Mailer.confirmation_instructions(Owner.first || Owner.new, "faketoken")
  end

  def reset_password_instructions
    Devise::Mailer.reset_password_instructions(Owner.first || Owner.new, "faketoken")
  end

  def unlock_instructions
    Devise::Mailer.unlock_instructions(Owner.first || Owner.new, "faketoken")
  end

  def email_changed
    Devise::Mailer.email_changed(Owner.first || Owner.new)
  end

  def password_change
    Devise::Mailer.password_change(Owner.first || Owner.new)
  end
end
