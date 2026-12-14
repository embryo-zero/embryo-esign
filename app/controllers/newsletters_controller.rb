# frozen_string_literal: true

class NewslettersController < ApplicationController
  skip_authorization_check

  def show; end

  def update
    # Embryo E-Sign (2026-12-13): never send people's email addresses to docuseal.com; the form just returns home.
    newsletter_params
  rescue StandardError => e
    Rails.logger.error(e)
  ensure
    redirect_to root_path
  end

  private

  def newsletter_params
    params.require(:user).permit(:email)
  end
end
