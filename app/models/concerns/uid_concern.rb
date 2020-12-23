# frozen_string_literal: true

module UidConcern
  extend ActiveSupport::Concern

  # Generates a three character uid chunk.
  def uid_chunk
    charset = ("a".."z").to_a - %w(b i l o s) + ("2".."9").to_a - %w(5 8)
    (0...3).map { charset.to_a[rand(charset.size)] }.join
  end

  # Generates a random room uid that uses the users name.
  def random_uid
    [owner.name_chunk, uid_chunk, uid_chunk].join('-').downcase
  end
  
  def random_user_uid
    "gl-#{(0...12).map { (65 + rand(26)).chr }.join.downcase}"
  end  
end
