# frozen_string_literal: true

RSpec.describe 'be_between matcher' do
  describe 'be_between with inclusive range' do
    let(:range) { 3..7 }

    it 'passes when actual is within the inclusive range' do
      expect([5, 3, 7]).to all(be_between(range.first, range.last).inclusive)
    end

    it 'fails when actual is outside the inclusive range' do
      [2, 8].each do |value|
        expect do
          expect(value).to be_between(range.first, range.last).inclusive
        end.to raise_error(RSpec::Expectations::ExpectationNotMetError,
                           /expected #{value} to be between 3 and 7 \(inclusive\)/)
      end
    end
  end

  describe 'be_between with exclusive range' do
    let(:range) { 3..7 }

    it 'passes when actual is within the exclusive range' do
      expect(5).to be_between(range.first, range.last).exclusive
    end

    it 'fails when actual is on the boundary of the exclusive range' do
      [3, 7].each do |value|
        expect do
          expect(value).to be_between(range.first, range.last).exclusive
        end.to raise_error(RSpec::Expectations::ExpectationNotMetError,
                           /expected #{value} to be between 3 and 7 \(exclusive\)/)
      end
    end
  end
end
