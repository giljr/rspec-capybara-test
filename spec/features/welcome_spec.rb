# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Welcomes' do
  scenario 'Mostra a mensagem de boas vindas' do
    visit(root_path)
    expect(page).to have_content('Benvindo ao Estudo sobre RSpec - Capybara!')
  end

  scenario 'Verificar o link de New post sem autenticação' do
    visit(posts_path)
    expect(page).to have_link('New post', href: new_post_path)
  end

  scenario 'Verificar a página about' do
    visit(about_path)
    expect(page).to have_content('Seguem links úteis:')
  end
end
