# frozen_string_literal: true

class RefreshTokenIssuer
  EXPIRATION = 30.days

  def self.issue_for(user)
    user.refresh_tokens.create!(
      token: SecureRandom.hex(64),
      expires_at: EXPIRATION.from_now
    )
  end
end
