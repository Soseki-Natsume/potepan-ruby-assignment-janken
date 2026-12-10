require_relative "judgement"

module JankenHands
  GU = 0.freeze
  CHOKI = 1.freeze
  PA = 2.freeze
  NOT_FIGHT = 3.freeze

  HANDS = [GU, CHOKI, PA, NOT_FIGHT].freeze

  LABELS = {
    GU => "グー",
    CHOKI => "チョキ",
    PA => "パー",
    NOT_FIGHT => "戦わない"
  }.freeze
end

result = nil

while result.nil? || result == Result::DRAW
  puts "じゃんけん ...
  0（グー）1（チョキ）2（パー）3（戦わない）"

  begin
    user_hand = gets.to_i
    raise ArgumentError, "0~3を入力してください" unless JankenHands::HANDS.include?(user_hand) 
  end

  return if user_hand == JankenHands::NOT_FIGHT
  cpu_hand = rand(3)
  result = judgeJanken(user_hand: user_hand, cpu_hand:cpu_hand)  
  puts "
  ---------------
  あなた: #{JankenHands::LABELS[user_hand]}
  相手: #{JankenHands::LABELS[cpu_hand]}
  ---------------
  #{result}
  "
end

