# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Post, type: :model do
  # --------------------- Validações ---------------------
  describe 'Validações' do
    subject(:post) { build(:post) }

    it 'é válido com title e body' do
      expect(post).to be_valid
    end

    it 'é inválido sem o title' do
      post.title = nil
      expect(post).not_to be_valid
      expect(post.errors[:title]).to include('não pode ficar em branco')
    end

    it 'é inválido sem o body' do
      post.body = nil
      expect(post).not_to be_valid
      expect(post.errors[:body]).to include('não pode ficar em branco')
    end
  end

  # --------------------- Associações ---------------------
  describe 'Associações' do
    it { is_expected.to belong_to(:user) }
  end
end
