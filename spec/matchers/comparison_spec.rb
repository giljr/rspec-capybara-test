# frozen_string_literal: true

RSpec.describe 'comparison matchers' do
  comparison_cases = {
    '>' => { pass: [5], fail: [2] },
    '<' => { pass: [2], fail: [5] },
    '>=' => { pass: [5, 3], fail: [2] },
    '<=' => { pass: [2, 3], fail: [5] },
    '==' => { pass: [3], fail: [2] },
    '===' => { pass: [3], fail: [2] }
  }

  comparison_cases.each do |op, values|
    describe "be #{op}" do
      values[:pass].each do |val|
        it "passes when actual is #{op} expected" do
          case op
          when '>'  then expect(val).to be > 3
          when '<'  then expect(val).to be < 3
          when '>=' then expect(val).to be >= 3
          when '<=' then expect(val).to be <= 3
          when '==' then expect(val).to eq 3
          when '==='then expect(val).to be === 3 # Style/CaseEquality offense

          end
        end
      end

      values[:fail].each do |val|
        it "fails when actual is not #{op} expected" do
          case op
          when '>'  then expect { expect(val).to be > 3 }.to raise_error(RSpec::Expectations::ExpectationNotMetError)
          when '<'  then expect { expect(val).to be < 3 }.to raise_error(RSpec::Expectations::ExpectationNotMetError)
          when '>=' then expect { expect(val).to be >= 3 }.to raise_error(RSpec::Expectations::ExpectationNotMetError)
          when '<=' then expect { expect(val).to be <= 3 }.to raise_error(RSpec::Expectations::ExpectationNotMetError)
          when '==' then expect { expect(val).to eq 3 }.to raise_error(RSpec::Expectations::ExpectationNotMetError)
          when '==='then expect { expect(val).to be === 3 }.to raise_error(RSpec::Expectations::ExpectationNotMetError)
          end
        end
      end
    end
  end
end
