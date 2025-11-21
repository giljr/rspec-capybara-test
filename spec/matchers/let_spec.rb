# frozen_string_literal: true

RSpec.describe 'let memoization with around hook' do
  around(:each) do |example|
    @counter = 0 # reset before each example
    example.run
  end

  let(:count) { @counter += 1 }

  it 'memoizes inside the same example' do
    expect(count).to eq(1)
    expect(count).to eq(1)
  end

  it 'restarts fresh for each example' do
    expect(count).to eq(1)
  end
end
# (order-independent)
# Use around or before(:each) to clear state so the demo is stable:
